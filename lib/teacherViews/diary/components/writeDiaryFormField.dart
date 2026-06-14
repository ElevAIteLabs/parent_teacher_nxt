import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:flutter/material.dart';

class writeDiaryFormField extends StatefulWidget {
  const writeDiaryFormField({Key? key}) : super(key: key);

  @override
  State<writeDiaryFormField> createState() => _writeDiaryFormFieldState();
}

class _writeDiaryFormFieldState extends State<writeDiaryFormField> {
  TextEditingController textarea = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextField(
      // maxLines: null,
      controller: textarea,
      keyboardType: TextInputType.multiline,
      maxLines: 6,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: tlightGray),
            borderRadius: BorderRadius.circular(8)),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: tlightGray),
            borderRadius: BorderRadius.circular(8)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        hintText: 'Write Here',
        // border: InputBorder.none,
        // hintText:
        //     'Your report should be at least 500 words long and include at least three sources (books, articles, or credible websites). Be sure to cite your sources using a recognized citation style, such as MLA or APA.',
        // focusedBorder: OutlineInputBorder(
        //     borderSide: BorderSide(
        //   width: 1,
        // ))
        filled: true,
        fillColor: tSecondaryGary,
      ),
    );
  }
}
