import 'package:first_video/core/theme/AppPallete.dart';
import 'package:first_video/core/utils/calculate_time.dart';
import 'package:first_video/core/utils/format_DMY.dart';
import 'package:first_video/features/blog/domain/entities/blog.dart';
import 'package:flutter/material.dart';

class BlogMorePage extends StatelessWidget {
  final Blog blog;

  const BlogMorePage({super.key, required this.blog});

  @override
  Widget build(BuildContext context) {
    print(blog.imageUrl);
  
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Scrollbar(
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  blog.title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                ),
            
                SizedBox(height: 12,) ,
                Text("By ${blog.posterName}") ,
                SizedBox(height: 12,) ,
                Text(
                  '${formatDatebyDMY(blog.createdAt)}  ${calculatereadingtime(blog.content)}' , 
                  style: TextStyle(
                    color: AppPallete.greyColor
                  ),
                ) ,
            
                SizedBox(height: 20) , 
                ClipRRect(
                  borderRadius: BorderRadius.circular(12) ,
                  child: Image.network(blog.imageUrl),
                  
                  
                ) , 
                SizedBox(height: 5,) , 
                Text(blog.content) ,     
                         
              ],
            ),
          ),
        ),
      ),
    );
  }
}
