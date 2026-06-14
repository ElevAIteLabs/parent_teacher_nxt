import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';

import '../constants/constants.dart';
import 'package:sizer/sizer.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    Key? key,
    this.hinttext,
    this.hintStyle,
    this.labelText,
    this.controllers,
    this.suffixStyle,
    this.suffixIcon,
    this.contentPadding,
    this.style,
    this.inputFormatters,
    this.suffixText,
    this.prefix,
    this.prefixicon,
    this.keyboardtype,
    this.validators,
  }) : super(key: key);
  final hinttext;
  final controllers;
  final prefix;
  final keyboardtype;
  final prefixicon;
  final hintStyle;
  final inputFormatters;
  final contentPadding;
  final style;
  final suffixStyle;
  final suffixText;
  final labelText;
  final suffixIcon;

  final validators;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(),
      height: 55,
      child: TextFormField(
        style: style,
        controller: controllers,
        validator: validators,
        keyboardType: keyboardtype,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          hintStyle: TextStyle(
              // height: 2.1,
              fontSize: isTab(context) ? 12.sp : 14.sp,
              fontWeight: FontWeight.w500,
              color: tGray),
          hintText: hinttext,
          prefix: prefix,
          prefixIcon: prefixicon,
          labelText: labelText,
          labelStyle: TextStyle(
              height: 0.1,
              fontSize: isTab(context) ? 12.sp : 14.sp,
              fontWeight: FontWeight.w500,
              color: tGray),
          fillColor: tWhite,
          filled: true,
          suffixStyle: suffixStyle,
          suffixIcon: suffixIcon,
          suffixText: suffixText,
          contentPadding: contentPadding,
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: tlightGray),
          ),
        ),
      ),
    );
  }
}
