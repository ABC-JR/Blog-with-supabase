

import 'package:first_video/core/usecases/usecases.dart';
import 'package:first_video/features/blog/domain/usecases/_all_.dart';
import 'package:first_video/features/blog/domain/usecases/upload_blog.dart';
import 'package:first_video/features/blog/presentation/bloc/blog_event.dart';
import 'package:first_video/features/blog/presentation/bloc/blog_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlogBloc extends Bloc<BlogEvent, BlogState> {
  final UploadBlog _uploadBlog;
  final GetAllBlogs _getAllBlogs;

  
  BlogBloc({
    required UploadBlog uploadBlog ,
     required GetAllBlogs getAllBlogs }) :
      _uploadBlog = uploadBlog , 
      _getAllBlogs = getAllBlogs ,  
     super(BlogInitial()) {
    on<BlogEvent>((event, emit) {
      emit(BlogLoading());
    });

    on<BlogUpload>((event , emit) async{
      // Here you would typically call a repository to upload the blog post
      // For demonstration, we'll just emit a success state with a dummy blog list
      final res = await _uploadBlog(
        UploadBlogParams(
          posterId: event.posterId, title: event.title, content: event.content, topics:event.topics, imagepath: event.imagepath)
      );

      res.fold(
        (l) => emit(BlogFailure(l.message))  , 
        (r) => emit(BlogSuccess())
      ) ; 

    });
    on<BlogEvent_GetAllBlog>((event  , emit) async{
      final res = await _getAllBlogs(NoParams());

      res.fold(
        (l) => emit(BlogFailure(l.message)), 
        (r)=> emit(BlogState_Success_All(blogs: r)));

    } );

  }
}
