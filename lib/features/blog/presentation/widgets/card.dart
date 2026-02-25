import 'package:first_video/core/utils/calculate_time.dart';
import 'package:first_video/features/blog/domain/entities/blog.dart';
import 'package:first_video/features/blog/presentation/pages/blog_more_page.dart';
import 'package:flutter/material.dart';

class MyCard extends StatelessWidget {
  final Blog blog;
  final Color color;

  const MyCard({super.key, required this.blog, required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context,MaterialPageRoute(builder: (context)=> BlogMorePage(blog: blog))
        );
      },
      child: Container(
        margin: EdgeInsets.all(16),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(color: color , 
          borderRadius: BorderRadius.circular(12)
        ),
        height: 200,
      
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: blog.tags
                        .map(
                          (e) => Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Chip(label: Text(e)),
                          ),
                        )
                        .toList(),
                  ),
                ),
                Text(
                  blog.title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                ),
              ],
            ),
      
            Text(
              'Reading time: ${calculatereadingtime(blog.content)} min',
              style: TextStyle(fontWeight: FontWeight.normal, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
