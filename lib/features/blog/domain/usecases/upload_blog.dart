import 'dart:io';

import 'package:first_video/core/error/failure.dart';
import 'package:first_video/core/usecases/usecases.dart';
import 'package:first_video/features/blog/domain/entities/blog.dart';
import 'package:first_video/features/blog/domain/repository/blog_repository.dart';
import 'package:fpdart/src/either.dart';

class UploadBlog implements Usecases<Blog, UploadBlogParams> {
  final BlogRepository blogRepository;
  

  UploadBlog(this.blogRepository);


  @override
  Future<Either<Failure, Blog>> call(UploadBlogParams params) async {
    try{
      return await blogRepository.uploadBlog(
        posterId: params.posterId,
        title: params.title,
        content: params.content,
        topics: params.topics,
        image: params.imagepath
      
      );
     
       
      
    }catch(e){
      return Left(Failure(e.toString()));
  }

}
}


class UploadBlogParams{
  final String posterId;
  final String title;
  final String content;
  final List<String> topics;
  final File imagepath;

  UploadBlogParams({
    required this.posterId,
    required this.title,
    required this.content,
    required this.topics,
    required this.imagepath,
  });


}