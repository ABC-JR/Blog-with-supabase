import 'dart:io';

import 'package:first_video/core/error/failure.dart';
import 'package:first_video/features/blog/domain/entities/blog.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class BlogRepository {
  Future<Either<Failure , Blog>> uploadBlog({
    required File image , 
    required String posterId,
    required String title,
    required String content,
    required List<String> topics,
  });


  Future<Either<Failure , List<Blog>>> getAllBlog();
}



