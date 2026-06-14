import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';


class TestForm extends StatelessWidget {
  const TestForm({
    Key? key,
    this.hinttext,
    this.controllers,
    this.validators,
    this.prefix,
    this.suffix,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines,
    this.hintStyle,
    this.readOnly,
  }) : super(key: key);
  final hinttext;
  final controllers;
  final validators;
  final prefix;
  final suffix;
  final prefixIcon;
  final suffixIcon;
  final maxLines;
  final hintStyle;
  final readOnly;
  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.symmetric(horizontal: 3.w,vertical: 1.h),
      margin: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 2.h),
      // height:50,
      child: TextFormField(
        readOnly: readOnly ?? false,
        maxLines: maxLines,
        controller: controllers,
        validator: validators,
        decoration: InputDecoration(
          prefix: prefix,
          suffix: suffix,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          fillColor: tBackground,
          filled: true,
          hintText: hinttext,
          hintStyle: hintStyle,
          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: tBackground)),
          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: tBackground)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(tDefaultPadding / 3),
          ),
        ),
      ),
    );
  }
}
