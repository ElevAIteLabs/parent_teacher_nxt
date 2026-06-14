import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

// import 'package:get/get.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../responsive.dart';

// ignore: must_be_immutable
class AssessmentGrid extends StatelessWidget {
  var data;
  AssessmentGrid({this.data});
  List gradientColors = [tlightGreenGradient, tgreenGradient, tredGradient];
  // List titles = ['Marks'.tr, 'attendence'.tr, 'Discipline'.tr];
  // List score = ['9', '10', '5'];

  // List performace = ['Good', 'Excellent', 'Need Improvement'];
  // List textColors = [lightGreen, tgreen, tlightred];
  // Color randomColor = Color(Random().nextInt(0xFFFFFFFF)).withOpacity(1.0);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        color: tWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 4,
            offset: Offset(0, 1),
            spreadRadius: 0,
          )
        ],
      ),
      child: Column(
        children: [
          Container(
            decoration: ShapeDecoration(
              color: Color.fromRGBO(36, 132, 58, 0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
              child: Row(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                Text(
                  'Child Assessment',
                  style: GoogleFonts.nunito(color: tBlackShade, fontSize: isTab(context) ? 14.sp : 12.sp, fontWeight: FontWeight.w600),
                ),
              ]),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
            child: GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: 1.7,
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 8,
              ),
              itemCount: data['merits'].length,
              itemBuilder: (BuildContext context, int index) {
                var listData = data['merits'][index];
                Color randomColor = Color(Random().nextInt(0xFFFFFFFF));

                return Container(
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment(1.00, 0.00),
                      end: Alignment(-1, 0),
                      colors: [
                        randomColor.withOpacity(1.0),
                        Color(0xFFFFFCFC).withOpacity(0.5),
                        Colors.white,
                      ],
                    ), // gradientColors[index],
                    shadows: [
                      BoxShadow(
                        color: Color(0x19000000),
                        blurRadius: 4,
                        offset: Offset(0, 1),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.35,
                              child: Text(
                                listData['name'] == null ? '0' : listData['name'].toString(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.nunito(
                                  color: tGray,
                                  fontSize: isTab(context) ? 14.sp : 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 1.h,
                        ),
                        Row(
                          children: [
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: listData['marks_scored'] == null ? '0' : listData['marks_scored'].toString(),
                                    style: GoogleFonts.nunito(
                                      color: tPrimaryColor,
                                      fontSize: isTab(context) ? 18.sp : 17.sp,
                                      fontWeight: FontWeight.w700,
                                      height: 0,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '/${listData['max_marks'] == null ? '0' : listData['max_marks'].toString()}',
                                    style: GoogleFonts.nunito(
                                      color: tBlackShade,
                                      fontSize: isTab(context) ? 18.sp : 17.sp,
                                      fontWeight: FontWeight.w700,
                                      height: 0,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.35,
                              child: Text(
                                listData["remarks"],
                                textAlign: TextAlign.end,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.nunito(
                                  color: tBlack,
                                  fontSize: isTab(context) ? 11.sp : 10.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
