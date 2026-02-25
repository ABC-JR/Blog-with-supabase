import 'dart:io';

import 'package:first_video/core/error/failure.dart';
import 'package:first_video/core/error/serverexception.dart';
import 'package:first_video/core/network/connection_network.dart';
import 'package:first_video/features/blog/data/data/datasources/blog_local_datasource.dart';
import 'package:first_video/features/blog/data/data/datasources/blog_remote_source.dart';
import 'package:first_video/features/blog/data/model/blog_model.dart';
import 'package:first_video/features/blog/domain/entities/blog.dart';
import 'package:first_video/features/blog/domain/repository/blog_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';



class BlogRepositoryImpl implements BlogRepository {
  BlogRemoteSource blogRemoteSource;  
  BlogLocalDatasourcesImp blogLocalDatasourcesImp;
  ConnectedNetwworkImp connectedNetwworkImp;
  
  BlogRepositoryImpl({required this.blogRemoteSource , 
    required this.blogLocalDatasourcesImp , 
    required this.connectedNetwworkImp , 
  
  });


  @override
  Future<Either<Failure, Blog>> uploadBlog({
    required File image,
     required String posterId, 
     required String title, 
     required String content, 
     required List<String> topics , 
  }) async{
    
    try{
       if(await (connectedNetwworkImp.internetConnection ==false)){
        return left(Failure('No internet connection'));
       }


    BlogModel  blogmodel = BlogModel(
      id: Uuid().v1(),
      posterId: posterId,
      title: title,
      content: content,
      imageUrl: '',
      tags: topics,
      createdAt: DateTime.now(),
    );
   
    var imageurl = await blogRemoteSource.uploadImage(image, blogmodel);

    blogmodel = blogmodel.copyWith(imageUrl: imageurl);
    final uploadedblog = await blogRemoteSource.uploadBlog(blogmodel);
    
    return Right(uploadedblog);

    }
  on Serverexception catch(e){
      return Left(Failure(e.message));
  }

}

  @override
  Future<Either<Failure, List<Blog>>> getAllBlog() async {
    try{
        if(await (connectedNetwworkImp.internetConnection ==false)){
          final blogs = blogLocalDatasourcesImp.loadblogs();
          return Right(blogs);
       }

      final blogs = await blogRemoteSource.getAllBlogs();
      blogLocalDatasourcesImp.upload(blogs: blogs);
      return Right(blogs);
    }
    on Serverexception catch(e){
      return Left(Failure(e.message));
    }
  }
}