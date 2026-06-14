import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
// import 'package:NXT_School_managment_teacher_parent/responsive.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({
    Key? key,
     this.height, this.width, this.margin, this.padding, this.child,
  }) : super(key: key);
  final height;
  final width;
  final margin;
  final padding;
  final child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:padding ,
      margin:margin ,
      width:width ,
      height:height ,
      decoration: BoxDecoration(
        color: tWhite,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [tBoxShadow]),
     
      child: child
      
    );
  }
}
