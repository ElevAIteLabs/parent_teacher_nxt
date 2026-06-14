import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/imageConstant.dart';
import '../../../responsive.dart';

class BottomsheetCard extends StatefulWidget {
  const BottomsheetCard({Key? key}) : super(key: key);

  @override
  State<BottomsheetCard> createState() => _BottomsheetCardState();
}

class _BottomsheetCardState extends State<BottomsheetCard> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: tBlack,
              ),
              width: 20.w,
              height: 0.5.h,
            ),
          ),
        ),
        Container(
          height: 60.h,
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  physics: ScrollPhysics(),
                  itemCount: 4,
                  itemBuilder: (BuildContext context, int index) {
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: isTab(context) ? 14 : 10,
                            vertical: isTab(context) ? 13 : 10),
                        decoration: BoxDecoration(
                            color: tWhite,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [tBoxShadow]),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: isTab(context) ? 60 : 50,
                              backgroundImage: AssetImage(Images.PROFILE),
                            ),
                            SizedBox(
                              width: 2.w,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Shrvan prjpt',
                                        style: TextStyle(
                                            color: tBlack,
                                            fontSize:
                                                isTab(context) ? 11.sp : 13.sp,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      Spacer(),
                                      Image.asset(
                                        Images.CALL,
                                        scale: isTab(context) ? 3 : 4,
                                      )
                                    ],
                                  ),
                                  Text(
                                    '7th class Section- B',
                                    style: TextStyle(
                                        color: tPrimaryColor,
                                        fontSize: isTab(context) ? 9.sp : 12.sp,
                                        fontWeight: FontWeight.w400),
                                  ),
                                  SizedBox(
                                    height: 0.5.h,
                                  ),
                                  Text(
                                    '1st Floor, Spline Arcade, Flat no 102, Ayyappa Society, Madhapur, Telangana 500081',
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                    style: TextStyle(
                                        color: tBlack,
                                        fontSize: isTab(context) ? 7.sp : 8.sp,
                                        fontWeight: FontWeight.w400),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  })),
        ),
      ],
    );
  }
}
