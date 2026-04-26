
import 'package:flutter/material.dart';

class Mytextfield extends StatelessWidget {
  final String text;
  final bool readonly;
  final TextEditingController? textcontroller;
  final bool isObsucuredtext;
  final VoidCallback? action;

  const Mytextfield({
    required this.text ,
    required this.textcontroller, 
    this.readonly = false , 
    this.isObsucuredtext = false , 
    this.action , 
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObsucuredtext , 
      onTap: action,
      controller: textcontroller,
      readOnly: readonly,
      
      decoration: InputDecoration(
        hintText: text , 
        labelText: text , 
        border: OutlineInputBorder() ,
      ),
      validator: (value){
        if (value== null || value.isEmpty){
          return 'Please enter some text';
        }
      }
      ,
    );
  }
}