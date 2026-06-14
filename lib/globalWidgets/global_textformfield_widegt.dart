import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class GlobalTextFieldWidget extends StatelessWidget {
  const GlobalTextFieldWidget({
    Key? key,
    this.hinttext,
    this.hintStyle,
    this.textStyle,
    required this.controller,
    this.validators,
    this.prefix,
    this.suffix,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines,
    this.readOnly,
  }) : super(key: key);
  final hinttext;
  final hintStyle;
  final textStyle;
  final controller;
  final validators;
  final prefix;
  final suffix;
  final prefixIcon;
  final suffixIcon;
  final maxLines;
  final readOnly;
  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.symmetric(horizontal: 3.w,vertical: 1.h),
      // margin: EdgeInsets.symmetric(vertical: 2.h),
      // height:50,
      child: TextFormField(
        readOnly: true,
        maxLines: maxLines,
        controller: controller,
        validator: validators,
        style: textStyle == null
            ? TextStyle(
                fontWeight: FontWeight.w500,
                color: tBlack,
                fontSize: isTab(context) ? 10.sp : 12.sp)
            : textStyle,
        decoration: InputDecoration(
          prefix: prefix,
          suffix: suffix,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          fillColor: tBackground,
          filled: true,
          hintText: hinttext,
          hintStyle: hintStyle == null
              ? TextStyle(
                  fontWeight: FontWeight.w500,
                  color: tBlack,
                  fontSize: isTab(context) ? 9.sp : 12.sp)
              : hintStyle,
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: tBackground),
              borderRadius: BorderRadius.circular(8)),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: tBackground),
              borderRadius: BorderRadius.circular(8)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(tDefaultPadding / 3),
          ),
        ),
      ),
    );
  }
}

class GlobalTextFieldWidget2 extends StatelessWidget {
  const GlobalTextFieldWidget2({
    Key? key,
    this.hinttext,
    this.hintStyle,
    this.textStyle,
    required this.controller,
    this.validators,
    this.prefix,
    this.suffix,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines,
    this.readOnly,
  }) : super(key: key);
  final hinttext;
  final hintStyle;
  final textStyle;
  final controller;
  final validators;
  final prefix;
  final suffix;
  final prefixIcon;
  final suffixIcon;
  final maxLines;
  final readOnly;
  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.symmetric(horizontal: 3.w,vertical: 1.h),
      // margin: EdgeInsets.symmetric(vertical: 2.h),
      // height:50,
      child: TextFormField(
        // readOnly: true,
        maxLines: maxLines,
        controller: controller,
        validator: validators,
        style: textStyle == null
            ? TextStyle(
                fontWeight: FontWeight.w500,
                color: tBlack,
                fontSize: isTab(context) ? 10.sp : 12.sp)
            : textStyle,
        decoration: InputDecoration(
          prefix: prefix,
          suffix: suffix,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          fillColor: tBackground,
          filled: true,
          hintText: hinttext,
          hintStyle: hintStyle == null
              ? TextStyle(
                  fontWeight: FontWeight.w500,
                  color: tBlack,
                  fontSize: isTab(context) ? 9.sp : 12.sp)
              : hintStyle,
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: tBackground),
              borderRadius: BorderRadius.circular(8)),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: tBackground),
              borderRadius: BorderRadius.circular(8)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(tDefaultPadding / 3),
          ),
        ),
      ),
    );
  }
}

class GlobalUnderLineTextFieldWidget extends StatelessWidget {
  const GlobalUnderLineTextFieldWidget({
    Key? key,
    this.hinttext,
    this.hintStyle,
    this.textStyle,
    required this.controller,
    this.validators,
    this.prefix,
    this.inputType,
    this.suffix,
    this.border,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines,
    this.readOnly,
  }) : super(key: key);
  final hinttext;
  final hintStyle;
  final textStyle;
  final inputType;
  final controller;
  final border;
  final validators;
  final prefix;
  final suffix;
  final prefixIcon;
  final suffixIcon;
  final maxLines;
  final readOnly;
  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.symmetric(horizontal: 3.w,vertical: 1.h),
      // margin: EdgeInsets.symmetric(vertical: 2.h),
      // height:50,
      child: TextFormField(
        maxLines: maxLines,
        controller: controller,
        validator: validators,
        readOnly: readOnly,
        keyboardType: inputType == null ? TextInputType.text : inputType,
        style: textStyle == null
            ? TextStyle(
                fontWeight: FontWeight.w500,
                color: tBlack,
                fontSize: isTab(context) ? 10.sp : 12.sp)
            : textStyle,
        decoration: InputDecoration(
          prefix: prefix,
          suffix: suffix,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          hintText: hinttext,
          hintStyle: hintStyle == null
              ? TextStyle(
                  fontWeight: FontWeight.w500,
                  color: tBlack,
                  fontSize: isTab(context) ? 9.sp : 12.sp)
              : hintStyle,
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: tlightGray),
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: tlightGray),
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
          ),
          border: UnderlineInputBorder(
            borderSide: BorderSide(color: tlightGray),
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
          ),
        ),
      ),
    );
  }
}
