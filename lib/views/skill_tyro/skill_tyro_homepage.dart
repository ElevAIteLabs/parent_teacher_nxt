import 'dart:ui';
import 'package:figma_squircle/figma_squircle.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/bottomNavigationParent.dart';
import 'package:NXT_School_managment_teacher_parent/views/skill_tyro/componants/skilltyro_Congratulations_Screen.dart';
import 'package:NXT_School_managment_teacher_parent/views/skill_tyro/componants/startquizScreen.dart';
import 'package:NXT_School_managment_teacher_parent/views/skill_tyro/componants/subcategory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:sizer/sizer.dart';

import '../../api_services/SkilltyroApiServices/skillTyroApiServices.dart';
import '../../constants/constants.dart';
import '../../globalWidgets/grasiant_color_text.dart';

class SkillTyroHomepageScreen extends StatefulWidget {
  const SkillTyroHomepageScreen({Key? key, this.studntDetails})
      : super(key: key);
  final studntDetails;

  @override
  State<SkillTyroHomepageScreen> createState() =>
      _SkillTyroHomepageScreenState();
}

class _SkillTyroHomepageScreenState extends State<SkillTyroHomepageScreen> with WidgetsBindingObserver {
  List<dynamic> assessmentList = []; // Changed to store the list of assessments
  Map<String, dynamic>? assessmentData;
  double _rating = 4.5;

  bool _showAll = false;

  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this); // Add observer
    fetchonlineassisment();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); // Remove observer
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      // App goes to the background
      // End the quiz and navigate back to SkillTyroHomepageScreen
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => SkillTyroHomepageScreen(
            studntDetails: widget.studntDetails,
          ),
        ),
        (route) => false,
      );
    }
  }

var resNOK;
  Future<void> fetchonlineassisment() async {
    try {
      // Extract required parameters with null checks
      final studentId = widget.studntDetails['student_id']?.toString();
      final sectionId = widget.studntDetails["student_section"]?['id']?.toString();

      // Check if required parameters are missing
      if (studentId == null || studentId.isEmpty || sectionId == null || sectionId.isEmpty) {
        setState(() {
          resNOK = 'NOK';
        });
        print('Error: Missing required parameters (student_id or section_id)');
        return;
      }

      var res = await SkillTyroApi().onlineassisment(
        context,
        studentId,
        sectionId,
      );

      if (res['status'] == 'OK') {
        setState(() {
          assessmentData = res; // Save the entire response
          assessmentList = List<dynamic>.from(res['message'] ?? []); // Ensure list is not null
        });

        print('Online assessment response: $res');
        print('Assessment List: $assessmentList');
      } else {
        
        setState(() {
            resNOK = res["status"];
//             log(response.toString());
          print('Error status: ${res["status"]}');
        });
      }
    } catch (error) {
      setState(() {
        resNOK = 'NOK';
      });
      print("Error: $error");
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        // Add this widget
        onWillPop: () async {
          Estu.navigateTo(
              context,
              BottomNavigationParent(
                studntDetails: widget.studntDetails,
                tabIndexId: 0,
              ));

          return false;
        },
        child:  Scaffold(
      backgroundColor: Color.fromRGBO(252, 246, 244, 1),
      appBar: AppBar(
               title: Column(
          children: [
            Text(
              widget.studntDetails['student_id']?.toString() ?? 'Unknown ID',
              style: TextStyle(
                  fontSize: isTab(context) ? 8.sp : 10.sp,
                  color: tBlack,
                  fontWeight: FontWeight.w600),
            ),
            Text(
              widget.studntDetails["student_section"]?['id']?.toString() ?? 'Unknown Section',
              style: TextStyle(
                  fontSize: isTab(context) ? 8.sp : 10.sp,
                  color: tBlack,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
        // backgroundColor: Colors.transparent,
        // backgroundColor: Color(0XFFFCF6F4),
        // leadingWidth: 68,
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0.0,
        // elevation: 0,
        flexibleSpace: ClipRRect(
          // borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)), // Optional rounded corners
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30), // Blur effect
            child: Container(
              // decoration: BoxDecoration(
              //  , // Semi-transparent effect
              // ),
            ),
          ),
        ),
        // leading: Padding(
        //   padding: EdgeInsets.symmetric(vertical: 3, horizontal: 3),
        //   child: Card(
        //     color: tWhite,
        //     shape:
        //         RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        //     child: ClipRRect(
        //       borderRadius: BorderRadius.circular(
        //           15), // Ensure image follows the Card's border radius
        //       child: Image.network(
        //         "https://cdn.pixabay.com/photo/2016/03/26/22/13/man-1281562_640.jpg",
        //         fit: BoxFit.cover, // Adjust based on your layout needs
        //       ),
        //     ),
        //   ),
        // ),
          leading: IconButton(
            onPressed: () {
              Estu. forceNavigateTo(context, 
              BottomNavigationParent(
                studntDetails: widget.studntDetails,
                tabIndexId: 0,
              ));
            },
            icon: Container(
                // margin: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Image.asset(
                  Images.ARROWLEFT,
                  scale: 4,
                  color: tPrimaryColor,
                )),
          ),

        // Container(
        // decoration: BoxDecoration(
        //   shape: ShapeDecoration(shape: ContinuousRectangleBorder(
        //     borderRadius: BorderRadius.only(
        //       topLeft: Radius.zero,
        //       bottomLeft: Radius.circular(10),
        //     bottomRight: Radius.circular(10))
        //   )),
        //   a
        // ),
        //   child: Text("data"),
        // )

        //  Card(
        //   color: tWhite,
        //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        //   child:Images(assetImage, scale: scale) ,
        // margin: EdgeInsets.only(left: 20, top: 5, bottom: 5),
        // height: 60,
        // width: 60,

        // decoration: BoxDecoration(

        // color: tWhite,
        // shape:

        // boxShadow: [tBoxShadow],

        // borderRadius: BorderRadius.circular(18),
        // image: DecorationImage(
        //     fit: BoxFit.cover,
        // image:
        //  )),

        // );

        // actions: [
        //   Padding(
        //     padding: EdgeInsets.only(right: 20),
        //     child: Image.asset(
        //       Images.NOTIFICATION_TRO,
        //       scale: 4,
        //     ),
        //   )
        // ],
      ),
      // appBar: AppBar(
      //   scrolledUnderElevation: 0.0,
      //   backgroundColor: Colors.white,
      //   centerTitle: true,
      //   // leadingWidth: 25,
      //   elevation: 0,
      //   titleSpacing: 0,
        // title: Column(
        //   children: [
        //     Text(
        //       widget.studntDetails['student_id'].toString(),
        //       style: TextStyle(
        //           fontSize: isTab(context) ? 12.sp : 14.sp,
        //           color: tBlack,
        //           fontWeight: FontWeight.w600),
        //     ),
        //     Text(
        //       widget.studntDetails["student_section"]['id'].toString(),
        //       style: TextStyle(
        //           fontSize: isTab(context) ? 12.sp : 14.sp,
        //           color: tBlack,
        //           fontWeight: FontWeight.w600),
        //     ),
        //   ],
        // ),
// 
      //   leading: IconButton(
      //     onPressed: () {
      //       Estu.navigateTo(
      //           context,
      //           BottomNavigationParent(
      //             tabIndexId: 0,
      //             studntDetails: widget.studntDetails,
      //           ));
      //     },
      //     icon: Container(
      //         // margin: EdgeInsets.all(12),
      //         decoration: BoxDecoration(
      //           borderRadius: BorderRadius.circular(4),
      //         ),
      //         child: Image.asset(
      //           Images.ARROWLEFT,
      //           scale: 4,
      //           color: tPrimaryColor,
      //         )),
      //   ),

      //   actions: [
      //     Padding(
      //       padding: EdgeInsets.only(right: 20),
      //       child: Image.asset(
      //         Images.NOTIFICATION_TRO,
      //         scale: 4,
      //       ),
      //     )
      //   ],
      // ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 0, vertical: 10),
          child: Column(
            children: [
              SizedBox(
                height: 1.h,
              ),
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: GestureDetector(
                      onTap: () {
                        // Estu.navigateTo(
                        //     context, SkillTyroCongratulationsScreen());
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, ' + (widget.studntDetails['student_name']?.toString().isNotEmpty == true 
                                ? widget.studntDetails['student_name'].toString() 
                                : 'Student'),
                            style: GoogleFonts.wixMadeforDisplay(
                              color: tBlack,
                              fontSize: isTab(context) ? 10.sp : 12.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          GradientText(
                            "Your Learning Journey Starts Here!",
                            gradient: LinearGradient(
                              colors: [
                                Color(0XFFFF006E),
                                Color(0XFFFFBE0B),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            style: GoogleFonts.wixMadeforDisplay(
                                fontSize: isTab(context) ? 8.sp : 9.sp,
                                fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 2.h,
              ),
              Container(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: tWhite,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x14020911),
                        blurRadius: 3,
                        offset: Offset(0, 1),
                        spreadRadius: 0,
                      )
                    ],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GradientText(
                              "85%",
                              gradient: LinearGradient(
                                colors: [
                                  Color(0XFFFF006E),
                                  Color(0XFFFFBE0B),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              style: GoogleFonts.amaranth(
                                  fontSize: isTab(context) ? 18.sp : 20.sp,
                                  fontWeight: FontWeight.w700),
                            ),

                            Text(
                              'Overall Score',
                              style: GoogleFonts.wixMadeforDisplay(
                                color: tGray,
                                fontSize: isTab(context) ? 8.sp : 9.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            // Row(
                            //   children: [
                            //     Text(
                            //       '4.5',
                            //       style: GoogleFonts.wixMadeforDisplay(
                            //         color: tBlack,
                            //         fontSize: isTab(context) ? 8.sp : 9.sp,
                            //         fontWeight: FontWeight.w700,
                            //       ),
                            //     ),
                            // RatingBar.builder(
                            //   initialRating: _rating,
                            //   minRating: 1,
                            //   glow: true,
                            //   ignoreGestures: true,
                            //   itemSize: 18,
                            //   direction: Axis.horizontal,
                            //   allowHalfRating: true,
                            //   itemCount: 5,
                            //   itemPadding:
                            //       EdgeInsets.symmetric(horizontal: 0.0),
                            //   itemBuilder: (context, _) => Icon(
                            //     Icons.star_rounded,
                            //     color: Color.fromARGB(255, 255, 117, 31),
                            //   ),
                            //   onRatingUpdate: (rating) {
                            //     setState(() {
                            //       _rating = rating;
                            //     });
                            //   },
                            // ),

                            // ],
                            // ),
                          ],
                        ),
                        GestureDetector(
                            onTap: () {
                              // Estu.navigateTo(
                              //     context, SkillTyroCongratulationsScreen());
                            },
                            child: Row(children: [
                              GradientText(
                                "View Results",
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0XFF4F4FED),
                                    Color(0XFF5936E4),
                                    Color(0XFF854DFC),
                                    Color(0XFFAD86FF),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                style: GoogleFonts.wixMadeforDisplay(
                                    fontSize: isTab(context) ? 10.sp : 12.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                              SizedBox(
                                width: 2.w,
                              ),
                              // Text("View Results"),
                              Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0XFF4F4FED),
                                      Color(0XFF5936E4),
                                      Color(0XFF854DFC),
                                      Color(0XFFAD86FF),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: Icon(Icons.arrow_forward_ios,
                                    color: Colors.white, size: 18),
                              ),
                            ])),
                      ])),
              SizedBox(
                height: 2.h,
              ),
              HeadingText(text: "Available Assessments"),
              SizedBox(
                height: 1.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child:resNOK=='NOK'?
                    Center(
                      child: Padding(
                        padding:   EdgeInsets.symmetric(vertical: 20),
                        child: Text(
                          "No Assessment Available",
                          style: GoogleFonts.wixMadeforDisplay(
                            fontSize: isTab(context) ? 10.sp : 12.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ),
                    )
                    :  // Check if assessmentList is empty
                
                 assessmentList.isEmpty
                    ? Center(
                        child:
                            CircularProgressIndicator(), // Show loading indicator
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: ScrollPhysics(),
                        itemCount: assessmentList.length,
                        itemBuilder: (context, index) {
                          final assessment = assessmentList[index];
                          // Safely parse values with null checks
                          final title =
                              assessment['title']?.toString() ?? 'No Title';
                          final subject =
                              assessment['subject_name']?.toString() ??
                                  'No Subject';
                          final marks =
                              assessment['total_marks']?.toString() ?? 'N/A';
                          final duration =
                              assessment['duration']?.toString() ?? 'N/A';

                          return GestureDetector(
                            onTap: () {
                              Estu.navigateTo(
                                  context,
                                  QuizPage(
                                    onlineassismentId: assessment['id']?.toString() ?? '',
                                    lastquestionId: "",
                                    studntDetails: widget.studntDetails,
                                    subjectName: assessment['subject_name']?.toString() ?? 'No Subject',
                                  ));
                            },
                            child: Container(
                              margin: EdgeInsets.only(top: 10),
                              padding: EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 10),
                              decoration: BoxDecoration(
                                color: tWhite,
                                boxShadow: [tBoxShadow],
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          title,
                                          style: GoogleFonts.wixMadeforDisplay(
                                            fontSize:
                                                isTab(context) ? 12.sp : 14.sp,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.deepPurple,
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        Wrap(
                                          spacing: 6.w,
                                          runSpacing: 8,
                                          children: [
                                            Text(
                                              subject,
                                              style:
                                                  GoogleFonts.wixMadeforDisplay(
                                                fontSize: isTab(context)
                                                    ? 8.sp
                                                    : 10.sp,
                                                fontWeight: FontWeight.w700,
                                                color: tBlack,
                                              ),
                                            ),
                                            Text(
                                              "Marks: $marks",
                                              style:
                                                  GoogleFonts.wixMadeforDisplay(
                                                fontSize: isTab(context)
                                                    ? 8.sp
                                                    : 10.sp,
                                                fontWeight: FontWeight.w500,
                                                color: tBlack,
                                              ),
                                            ),
                                            Text(
                                              "Duration: ${duration != 'N/A' ? '$duration min' : duration}",
                                              style:
                                                  GoogleFonts.wixMadeforDisplay(
                                                fontSize: isTab(context)
                                                    ? 8.sp
                                                    : 10.sp,
                                                fontWeight: FontWeight.w500,
                                                color: tBlack,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Center(
                                    child: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0XFF4F4FED),
                                            Color(0XFF5936E4),
                                            Color(0XFF854DFC),
                                            Color(0XFFAD86FF),
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Icon(
                                        Icons.arrow_forward_ios,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
              // SizedBox(
              //   height: 2.h,
              // ),
              HeadingText(text: "Upcoming Tests"),
              // SizedBox(
              //   height: 1.h,
              // ),
              // SizedBox(
              //   height: 18.h,
              //   child: ListView.builder(
              //     padding: EdgeInsets.only(left: 10),
              //     shrinkWrap: true,
              //     scrollDirection: Axis.horizontal,
              //     itemCount: 10, // Replace with your actual item count
              //     itemBuilder: (context, index) {
              //       return Container(
              //         width: 250, // Adjust width as needed
              //         margin: EdgeInsets.all(8),
              //         decoration: BoxDecoration(
              //           color: Colors.white,
              //           borderRadius: BorderRadius.circular(20),
              //           boxShadow: [
              //             BoxShadow(
              //               color: Colors.grey.withOpacity(0.3),
              //               spreadRadius: 2,
              //               blurRadius: 5,
              //             ),
              //           ],
              //         ),
              //         child: Padding(
              //           padding: EdgeInsets.all(12),
              //           child: Column(
              //             crossAxisAlignment: CrossAxisAlignment.start,
              //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //             children: [
              //               Column(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 children: [
              //                   Text(
              //                     "Mathematics - Algebra",
              //                     style: TextStyle(
              //                       fontSize: 12.sp,
              //                       fontWeight: FontWeight.bold,
              //                     ),
              //                   ),
              //                   SizedBox(height: 4),
              //                   Row(
              //                     children: [
              //                       Icon(
              //                         Icons.timelapse_rounded,
              //                         color: Colors.grey,
              //                       ),
              //                       SizedBox(
              //                         width: 1.w,
              //                       ),
              //                       Text(
              //                         "2h 30m",
              //                         style: TextStyle(
              //                           fontSize: 14,
              //                           color: Colors.grey,
              //                         ),
              //                       ),
              //                     ],
              //                   ),
              //                 ],
              //               ),
              //               ElevatedButton(
              //                 onPressed: () {
              //                   // Add button action
              //                 },
              //                 style: ElevatedButton.styleFrom(
              //                   elevation: 0,
              //                   backgroundColor: Colors.transparent,
              //                   shadowColor: Colors.transparent,
              //                   overlayColor: Colors.transparent,
              //                   shape: SmoothRectangleBorder(

              //                         borderRadius: SmoothBorderRadius(

              //                           cornerRadius: isTab(context) ? 10 : 20,
              //                           cornerSmoothing: 1.0,
                                        
              //                         ),
              //                       ),
                              
                      
              //                 ),
              //                 child: Ink(
              //                   decoration: BoxDecoration(
                                  
              //                     gradient: LinearGradient(
              //                       colors: [
              //                         Color(0XFF4F4FED),
              //                         Color(0XFF5936E4),
              //                         Color(0XFF854DFC),
              //                         Color(0XFFAD86FF),
              //                       ],
              //                       begin: Alignment.topLeft,
              //                       end: Alignment.bottomRight,
              //                     ),
              //                     borderRadius: BorderRadius.circular(14),
              //                   ),
              //                   child: Container(
              //                     alignment: Alignment.center,
              //                     child: Padding(
              //                       padding:   EdgeInsets.symmetric(vertical: 10, ),
              //                       child: Text(
              //                         "Start Now",
              //                         textAlign: TextAlign.center,
              //                         style: GoogleFonts.wixMadeforDisplay(
              //                           fontWeight: FontWeight.w700,
              //                           fontSize: isTab(context) ? 10.sp : 12.sp,
              //                           color: Colors.white,
              //                         ),
              //                       ),
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //             ],
              //           ),
              //         ),
              //       );
              //     },
              //   ),
              // ),
              // SizedBox(
              //   height: 1.h,
              // ),
            ],
          ),
        ),
      ),
    )
  ); }
}

class HeadingText extends StatelessWidget {
  final String text;

  const HeadingText({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Text(
            text,
            style: GoogleFonts.amaranth(
              color: Colors.black,
              fontSize: isTab(context) ? 13.sp : 15.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
