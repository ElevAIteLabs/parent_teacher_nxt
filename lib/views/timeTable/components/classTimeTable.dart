import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class ClassTimetable extends StatefulWidget {
  const ClassTimetable({
    Key? key,
    required this.colors,
    required this.classes,
    required this.roomno,
    this.timeTable,
  }) : super(key: key);

  final List colors;
  final List<String> classes;
  final List<String> roomno;
  final timeTable;

  @override
  State<ClassTimetable> createState() => _ClassTimetableState();
}

class _ClassTimetableState extends State<ClassTimetable> {
  int itemCount = 4;
  late ScrollController _scCOntroller;
  bool loadMore = false;
  @override
  void initState() {
    _scCOntroller = ScrollController()
      ..addListener(() {
        addMore();
      });

    super.initState();
  }

  addMore() async {
    FocusManager.instance.primaryFocus?.unfocus();

    {
      if (_scCOntroller.position.extentAfter == 0) {
        setState(() {
          loadMore = true;
        });

        setState(() {
          itemCount = 9;
        });
        setState(() {
          loadMore = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.timeTable == null
        ? Center(child: CircularProgressIndicator())
        : ListView.builder(
            // controller: _scCOntroller,
            shrinkWrap: true,
            itemCount: widget.timeTable.length,
            scrollDirection: Axis.vertical,
            physics: ScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.8.h),
                child: Container(
                  padding: EdgeInsets.only(left: 5),
                  decoration: BoxDecoration(
                    color: widget.colors[index % widget.colors.length],
                    borderRadius: BorderRadiusDirectional.only(
                        bottomStart: Radius.circular(6),
                        topStart: Radius.circular(6),
                        topEnd: Radius.circular(6),
                        bottomEnd: Radius.circular(6)),
                  ),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: tWhite,
                      borderRadius: BorderRadiusDirectional.only(
                          topEnd: Radius.circular(6),
                          bottomEnd: Radius.circular(6)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          // "",
                          widget.timeTable[index]['subject']['subject_name'],
                          style: TextStyle(
                              color: tBlack,
                              fontSize: isTab(context) ? 10.sp : 12.sp,
                              fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: 1.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Room No:  ".tr +
                                  widget.timeTable[index]['class_room']
                                      ['class_room_title'],
                              //  " ${widget.roomno[index]}",
                              style: TextStyle(
                                  color: tGreen,
                                  fontSize: isTab(context) ? 8.sp : 10.sp,
                                  fontWeight: FontWeight.w600),
                            ),
                            Spacer(),
                            RichText(
                              text: TextSpan(children: [
                                TextSpan(
                                  text: widget.timeTable[index]['period']
                                          .toString() +
                                      ' ',
                                  style: GoogleFonts.nunito(
                                      color: tGreen,
                                      fontSize: isTab(context) ? 8.sp : 10.sp,
                                      fontWeight: FontWeight.w600),
                                ),

                                // WidgetSpan(
                                //   child: Transform.translate(
                                //     offset: const Offset(0.0, -2.0),
                                //     child: Text(
                                //       'st ',
                                //       style: GoogleFonts.nunito(
                                //           color: tGreen,
                                //           fontSize:
                                //               isTab(context) ? 8.sp : 10.sp,
                                //           fontWeight: FontWeight.w600),
                                //     ),
                                //   ),
                                // ),
                                TextSpan(
                                  text: "period".tr,
                                  style: GoogleFonts.nunito(
                                      color: tGreen,
                                      fontSize: isTab(context) ? 8.sp : 10.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                              ]),
                            ),

                            // Text(
                            //   '1st ' + "period".tr,
                            //   style: TextStyle(
                            //       color: tGreen,
                            //       fontSize: isTab(context) ? 8.sp : 10.sp,
                            //       fontWeight: FontWeight.w600),
                            // ),
                          ],
                        ),
                        SizedBox(
                          height: 1.5.h,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              Images.CLOCK_ICON,
                              scale: 3.5,
                            ), // Icon(Icons.av_timer_sharp),
                            SizedBox(
                              width: 1.w,
                            ),
                            Text(
                              widget.timeTable[index]['time_from'] +
                                  " to " +
                                  widget.timeTable[index]['time_to'],
                              style: TextStyle(
                                  color: tGray,
                                  fontSize: isTab(context) ? 8.sp : 10.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                            Spacer(),

                            RichText(
                              text: TextSpan(children: [
                                TextSpan(
                                  text: widget.timeTable[index]['class']
                                          ['title'] +
                                      widget.timeTable[index]['section']
                                          ['section_name'],
                                  style: GoogleFonts.nunito(
                                      color: tBlack,
                                      fontSize: isTab(context) ? 8.sp : 11.sp,
                                      fontWeight: FontWeight.w600),
                                ),
                                // WidgetSpan(
                                //   child: Transform.translate(
                                //     offset: const Offset(0.0, -2.0),
                                //     child: Text(
                                //       'th ',
                                //       style: GoogleFonts.nunito(
                                //           color: tBlack,
                                //           fontSize: isTab(context) ? 8.sp : 11.sp,
                                //           fontWeight: FontWeight.w600),
                                //     ),
                                //   ),
                                // ),
                                //   TextSpan(
                                //     text: "class".tr,
                                //     style: GoogleFonts.nunito(
                                //         color: tBlack,
                                //         fontSize: isTab(context) ? 8.sp : 11.sp,
                                //         fontWeight: FontWeight.w600),
                                //   ),
                              ]),
                            ),

                            // Text(
                            //   '9th ' + 'class'.tr,
                            //   style: TextStyle(
                            //       color: tBlack,
                            //       fontSize: isTab(context) ? 8.sp : 10.sp,
                            //       fontWeight: FontWeight.w600),
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
  }
}
