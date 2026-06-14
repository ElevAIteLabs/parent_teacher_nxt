// import 'package:NXT_School_managment_teacher_parent/views/library/library_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/constants.dart';
import '../../globalFuctions/globalAppbar.dart';
import 'teacher_library_books_details_screen.dart';

class TeacherLibraryBooks extends StatelessWidget {
  const TeacherLibraryBooks({Key? key, this.studentId}) : super(key: key);
  final studentId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: tBackgraundColor,
        appBar: globalAppBar(context, 'books_details'.tr),  
        body: TeacherLibraryBooksBody());
  }
}
