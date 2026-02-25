import 'package:first_video/core/error/failure.dart';
import 'package:first_video/core/error/serverexception.dart';
import 'package:first_video/core/usecases/usecases.dart';
import 'package:first_video/features/blog/domain/entities/blog.dart';
import 'package:first_video/features/blog/domain/repository/blog_repository.dart';
import 'package:fpdart/fpdart.dart';

class GetAllBlogs implements Usecases<List<Blog>  , NoParams>{
  final BlogRepository blogRepository;
  GetAllBlogs({
    required this.blogRepository
  });
  @override
  Future<Either<Failure, List<Blog>>> call(NoParams params) {
    try{
      return blogRepository.getAllBlog();
    }catch(e){
      throw Left(Failure(e.toString()));
    }
  }
  
}