// import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/components/noticeBoard.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/notification_teacher/components/noticeBoard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../responsive.dart';

class NoticeBorad extends StatelessWidget {
  const NoticeBorad({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: globalAppBar(context, "notice_board".tr),
      // AppBar(
      //   scrolledUnderElevation: 0.0,
      //   centerTitle: true,
      //   leading: GestureDetector(
      //     onTap: () {
      //       Estu.navigateBack(context);
      //     },
      //     child: Container(
      //       margin: EdgeInsets.all(12),
      //       decoration: BoxDecoration(
      //           borderRadius: BorderRadius.circular(4),
      //           border: Border.all(color: tGray, width: 1)),
      //       child: Icon(
      //         Icons.keyboard_arrow_left,
      //         color: tBlack,
      //         size: isTab(context) ? 20 : 30,
      //       ),
      //     ),
      //   ),
      //   backgroundColor: tWhite,
      //   title: Text(
      //     'Notice Board',
      //     style: GoogleFonts.nunito(
      //         color: tBlack,
      //         fontSize: isTab(context) ? 10.sp : 13.sp,
      //         fontWeight: FontWeight.w700),
      //   ),
      // ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [NoticeBoard()],
          ),
        ),
      ),
    );
  }
}
