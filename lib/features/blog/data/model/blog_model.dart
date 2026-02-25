import 'package:first_video/features/blog/domain/entities/blog.dart';

class BlogModel extends Blog {
  BlogModel({
    required String id,
    required String posterId,
    required String title,
    required String content,
    required String imageUrl,
    required List<String> tags,
    required DateTime createdAt,
    super.posterName

  }) : super(
          id: id,
          posterId: posterId,
          title: title,
          content: content,
          imageUrl: imageUrl,
          tags: tags,
          createdAt: createdAt,
          
        );

  factory BlogModel.fromJson(Map<String, dynamic> json) {
    return BlogModel(
      id: json['id'] as String? ?? '',
      posterId: json['poster_id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      imageUrl: json['image_url'] as String? ?? '',
      tags: List<String>.from(json['topics'] ?? []),
     createdAt: DateTime.parse(json['createdAt']) as DateTime? ?? DateTime.now() 
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'poster_id': posterId,
      'title': title,
      'content': content,
      'image_url': imageUrl,
      'topics': tags,
      'createdAt': createdAt.toIso8601String(),
    };
  }


    BlogModel copyWith({
    String? id,
    String? posterId,
    String? title,
    String? content,
    String? imageUrl,
    List<String>? tags,
    DateTime? createdAt,
    String? postername
  }) {
    return BlogModel(
      id: id ?? this.id,
      posterId: posterId ?? this.posterId,
      title: title ?? this.title,
      content: content ?? this.content,
      imageUrl: imageUrl ?? this.imageUrl,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      posterName: postername ?? this.posterName
    );
  }
}