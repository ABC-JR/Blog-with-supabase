import 'dart:io';

import 'package:first_video/core/error/serverexception.dart';
import 'package:first_video/features/blog/data/model/blog_model.dart';
import 'package:first_video/features/blog/domain/entities/blog.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class BlogRemoteSource {
  Future<BlogModel> uploadBlog(BlogModel blogmodel);
  Future<String> uploadImage(File image, BlogModel blogmodel);
  Future<List<BlogModel>> getAllBlogs();
}

class BlogRemoteSourceImpl implements BlogRemoteSource {
  SupabaseClient supabasclient;
  BlogRemoteSourceImpl({required this.supabasclient});

  @override
  Future<BlogModel> uploadBlog(BlogModel blogmodel) async {
    try {
      final response = await supabasclient
          .from('blogs')
          .insert(blogmodel.toJson())
          .select();

      return BlogModel.fromJson(response.first);
    } catch (e) {
      throw Serverexception(message: e.toString());
    }
  }

  @override
  Future<String> uploadImage(File image, BlogModel blogmodel) async {
    try {
      await supabasclient.storage
          .from('blog_images')
          .upload('${blogmodel.id}.jpg', image);

      return supabasclient.storage
          .from('blog_images')
          .getPublicUrl('${blogmodel.id}.jpg');
    } catch (e) {
      throw Serverexception(message: e.toString());
    }
  }

  @override
  Future<List<BlogModel>> getAllBlogs() async {
    try {
      final res = await supabasclient.from('blogs').select('* profiles(name)');
      // return res.map((blog)=> BlogModel.fromJson(blog)
      // .copyWith(
      //   postername: blog['profiles']['name']
      // ))
      // .toList();
      return res
          .map(
            (blog) => BlogModel.fromJson(
              blog,
            ).copyWith(postername: blog['profiles']?['name'] ?? 'Unknown'),
          )
          .toList();
    } catch (e) {
      throw Serverexception(message: e.toString());
    }
  }
}
