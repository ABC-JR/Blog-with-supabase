

import 'dart:io';

import 'package:flutter/foundation.dart';

@immutable
sealed class BlogEvent {}


class BlogUpload extends BlogEvent {
  final String posterId;
  final String title;
  final String content;
  final List<String> topics;
  final File imagepath;
  BlogUpload({
    required this.posterId,
    required this.title,
    required this.content,
    required this.topics,
    required this.imagepath,
  });
  

}

class BlogEvent_GetAllBlog extends BlogEvent{
}