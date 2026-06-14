import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';

class CustomTextFormField1 extends StatelessWidget {
  const CustomTextFormField1({
    Key? key,
    this.hinttext,
    this.controllers,
    this.validators,
    this.prefixIcon,
    this.suffixIcon,
    this.hintStyle,
  }) : super(key: key);
  final hinttext;
  final controllers;
  final validators;
  final prefixIcon;
  final suffixIcon;
  final hintStyle;
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(boxShadow: [tBoxShadow]),
        height: 55,
        child: TextFormField(
          controller: controllers,
          validator: validators,
          decoration: InputDecoration(
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            fillColor: tWhite,
            filled: true,
            hintText: hinttext,
            hintStyle: hintStyle,
            enabledBorder:
                OutlineInputBorder(borderSide: BorderSide(color: tBackground)),
            focusedBorder:
                OutlineInputBorder(borderSide: BorderSide(color: tBackground)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(tDefaultPadding / 3),
            ),
          ),
        ));
  }
}
