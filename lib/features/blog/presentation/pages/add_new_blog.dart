import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:first_video/core/theme/AppPallete.dart';
import 'package:first_video/core/utils/pick_image.dart';
import 'package:first_video/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:first_video/features/blog/presentation/bloc/blog_event.dart';
import 'package:first_video/features/blog/presentation/bloc/blog_state.dart';
import 'package:first_video/features/blog/presentation/pages/blog_page.dart';
import 'package:first_video/features/blog/presentation/widgets/blog_editor.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class AddNewBlog extends StatefulWidget {
  const AddNewBlog({super.key});

  @override
  State<AddNewBlog> createState() => _AddNewBlogState();
}

class _AddNewBlogState extends State<AddNewBlog> {
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController contentcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();

  List<String> selectedoptions = [];
  File? file;

  void pickerImage() async {
    final pickedImage = await pickimage();
    if (pickedImage != null) {
      setState(() {
        file = pickedImage;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              final posterid = Supabase.instance.client.auth.currentUser?.id;
              if (posterid == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('User not logged in.')),
                );
                return;
              }

              context.read<BlogBloc>().add(
                BlogUpload(
                  posterId: posterid,
                  title: titlecontroller.text.trim(),
                  content: contentcontroller.text.trim(),
                  topics: selectedoptions,
                  imagepath: file!,
                ),
              );
            },
            icon: Icon(Icons.done),
          ),
        ],
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        listener: (context, state) {
          if (state is BlogFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is BlogSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Blog uploaded successfully!')),
            );
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BlogPage()),
            );
          }
        },
        builder: (context, state) {
          if (state is BlogLoading) {
            return Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: formkey,
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      print('before');
                      pickerImage();
                      print('after');
                    },
                    child: file != null
                        ? Container(
                            height: 150,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: FileImage(file!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                        : DottedBorder(
                            options: RoundedRectDottedBorderOptions(
                              color: Colors.white,
                              strokeWidth: 2,
                              dashPattern: [10, 10],
                              borderPadding: EdgeInsets.all(10),
                              strokeCap: StrokeCap.round,
                              radius: Radius.circular(10),
                            ),

                            child: Container(
                              height: 150,
                              width: double.infinity,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.folder_open),
                                  Text('Select an image'),
                                ],
                              ),
                            ),
                          ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children:
                          [
                                'Bussiness',
                                'Technology',
                                'Politics',
                                'Sports',
                                'Programming',
                              ]
                              .map(
                                (e) => Padding(
                                  padding: const EdgeInsets.all(5.0),

                                  child: GestureDetector(
                                    onTap: () {
                                      if (selectedoptions.contains(e)) {
                                        selectedoptions.remove(e);
                                      } else {
                                        selectedoptions.add(e);
                                      }
                                      setState(() {});
                                    },

                                    child: Chip(
                                      color: selectedoptions.contains(e)
                                          ? MaterialStatePropertyAll(
                                              AppPallete.gradient1,
                                            )
                                          : MaterialStatePropertyAll(
                                              AppPallete.transparentColor,
                                            ),
                                      label: Text(e),
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                  ),
                  
                  
                  BlogEditor(controller: titlecontroller, hintText: 'Title'),
                  SizedBox(height: 20),

                  BlogEditor(
                    controller: contentcontroller,
                    hintText: 'Content',
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
