import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// ignore_for_file: must_be_immutable
import 'package:percent_indicator/percent_indicator.dart';
import 'dart:developer';
import 'dart:async';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:NXT_School_managment_teacher_parent/views/payfees/components/feepaymenthistory.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/components/pay_fees_container_widget.dart';
// import 'package:NXT_School_managment_teacher_parent/views/payfees/payFeeTab/payFeeLIst.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/components/payment_tabs.dart';
// import 'package:NXT_School_managment_teacher_parent/views/studentcard/studentcard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../../globalWidgets/grasiant_color_text.dart';

class subcatagory_of_subject extends StatefulWidget {
  const subcatagory_of_subject({super.key});

  @override
  _subcatagory_of_subjectState createState() => _subcatagory_of_subjectState();
}

class _subcatagory_of_subjectState extends State<subcatagory_of_subject> {
  
 
   
  

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFFCF6F4),
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        leading: GestureDetector(
          onTap:(){

           Estu.navigateBack(context);
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 8,horizontal: 8),
            decoration: BoxDecoration(
              boxShadow: [tBoxShadow],
              color:  Color(0XFFFCF6F4),
              borderRadius: BorderRadius.circular(12),
            
            ),
            child: Icon(Icons.arrow_back_ios_rounded),
          ),
        ),
          backgroundColor: Color(0XFFFCF6F4),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical:5,horizontal: 0),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: 10, // Number of items
                    itemBuilder: (context, index) {
                      return
            Container(
              
              margin: EdgeInsets.symmetric(vertical: 5,horizontal: 20),
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: tWhite,
                boxShadow: [tBoxShadow]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 
                  Row(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                           
                          Text("Algebra",
                              style: GoogleFonts.wixMadeforDisplay(
                                  fontSize: isTab(context) ? 12.sp : 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: tBlack)),
                          
                        ],
                      ),
                      Row(
                        children: [
                          // Image.asset(
                          //   Images.SQAURE_TYRO_ICON,
                          //   scale: 4,
                          // ),
                          // SizedBox(
                          //   width: 1.w,
                          // ),
                          // Icon(Icons.tro),
                          // Image.asset(
                          //   Images.CONGRATULATION_ICON,
                          //   scale: 20,
                          // ),
                          Text("18m 35s.",
                              style: GoogleFonts.wixMadeforDisplay(
                                  fontSize: isTab(context) ? 8.sp : 10.sp,
                                  fontWeight: FontWeight.w600,
                                  color: tGray)),
                          Text("15",
                              style: GoogleFonts.wixMadeforDisplay(
                                  fontSize: isTab(context) ?8.sp : 10.sp,
                                  fontWeight: FontWeight.w700,
                                  color: tredcolor)),
                          Text("/20",
                              style: GoogleFonts.wixMadeforDisplay(
                                  fontSize: isTab(context) ? 8.sp : 10.sp,
                                  fontWeight: FontWeight.w700,
                                  color: tBlack)),
                        ],
                      )
                    ],
                  ),
                  
                   Text("Mathematics",
                      style: GoogleFonts.wixMadeforDisplay(
                          fontSize: isTab(context) ? 8.sp : 10.sp,
                          fontWeight: FontWeight.w600,
                          color: tPrimaryColor)),
                          SizedBox(height: 0.5.h,),
                   Text("12 Mar 2025",
                      style: GoogleFonts.wixMadeforDisplay(
                          fontSize: isTab(context) ? 8.sp : 10.sp,
                          fontWeight: FontWeight.w500,
                          color: tGray)),
                 
                ],
              ),
            );}),
          )
          
        
  
                     
             
        ],
      ),
    );
  }

  
}
