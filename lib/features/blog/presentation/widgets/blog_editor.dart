import 'package:flutter/material.dart';

class BlogEditor extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
   BlogEditor({super.key , 
  required this.controller ,
  required this.hintText
   });


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        border: InputBorder.none ,
      ),
      maxLength: null,
      validator: (value){
        if(value == null || value.isEmpty){
          return '${hintText} can not be empty';
        }
        return null;
      }
    );
  }
}