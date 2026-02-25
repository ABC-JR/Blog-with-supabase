import 'package:first_video/features/blog/data/model/blog_model.dart';
import 'package:hive/hive.dart';

abstract class BlogLocalDatasource {
  void upload({required List<BlogModel> blogs});
  List<BlogModel> loadblogs();
}



class BlogLocalDatasourcesImp implements BlogLocalDatasource{
  final Box box;


  BlogLocalDatasourcesImp({
    required this.box
  });





  
  @override
  List<BlogModel> loadblogs() {
    List<BlogModel> outputs = [];
    for(int i = 0; i < box.length; i++){
        outputs.add(BlogModel.fromJson(box.getAt(i)));
    }


    return outputs;
  }

  @override
  void upload({required List<BlogModel> blogs}) {
    box.clear();
    for(int i =0; i< blogs.length; i++){
        box.add(blogs[i].toJson());
    }
  }
  
}