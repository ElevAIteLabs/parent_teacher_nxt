
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';


class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    Key? key,
    this.hinttext,
    this.controllers,
    this.validators, this.prefix, this.suffix, this.prefixIcon, this.suffixIcon, this.maxLines,
  }) : super(key: key);
  final hinttext;
  final controllers;
  final validators;
  final prefix;
  final suffix;
  final prefixIcon;
  final suffixIcon;
  final maxLines;
  @override
  Widget build(BuildContext context) {
    return Container(
      
      height:  6.h,
      child: TextFormField(
        style: TextStyle(fontSize: isTab(context)?9.sp:12.sp),
         
           maxLines: maxLines,
        controller: controllers,
        validator: validators,
        decoration: InputDecoration(
        contentPadding: EdgeInsets.only(bottom: 5.h,top: 5.h),
          prefix: prefix,
          suffix:suffix ,
          prefixIcon: prefixIcon,
          suffixIcon:suffixIcon ,
          fillColor: tWhite,
          filled: true,
          hintText: hinttext,                                                                                           
          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(tDefaultPadding / 3),
          ),
        ),
      ),
    );
  }
}
