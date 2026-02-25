import 'package:first_video/core/theme/AppPallete.dart';
import 'package:first_video/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:first_video/features/blog/presentation/bloc/blog_event.dart';
import 'package:first_video/features/blog/presentation/bloc/blog_state.dart';
import 'package:first_video/features/blog/presentation/pages/add_new_blog.dart';
import 'package:first_video/features/blog/presentation/widgets/card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class BlogPage extends StatefulWidget {
  const BlogPage({super.key});

  @override
  State<BlogPage> createState() => _BlogPageState();
}

class _BlogPageState extends State<BlogPage> {
  @override
  void initState() {
    // TODO: implement initState
    context.read<BlogBloc>().add(BlogEvent_GetAllBlog());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBodyBehindAppBar: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Center(child: Text('The Blog')),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddNewBlog()),
              );
            },
            icon: Icon(Icons.add_circle_rounded),
          ),
        ],
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        listener: (context, state) {
          if(state  is BlogFailure){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:  Text(state.message.toString())));
          }

        },
        builder: (context, state) {
          if(state is BlogLoading){
            return CircularProgressIndicator();
          }
          if(state is BlogState_Success_All){
            return ListView.builder(
              itemCount: state.blogs.length,
              itemBuilder: (context , index){
                var color_us = index % 3 == 0
               ? AppPallete.gradient1  : 
               index % 3 == 1 ? AppPallete.gradient2 : AppPallete.gradient3
                ;

                final getblog = state.blogs[index];

                return MyCard(blog: getblog, color: color_us);
              }
              
            );
          }
          if(state is BlogFailure){
            return Center(
              child: Text(state.message.toString()),
            );
          }

          
          return Center(child: Text('You are logged in as'));
        
        },
      ),
    );
  }
}
