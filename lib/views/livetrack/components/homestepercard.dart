import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class HomeSteperCard extends StatefulWidget {
  const HomeSteperCard({Key? key, this.routeDetails}) : super(key: key);
  final routeDetails;

  @override
  State<HomeSteperCard> createState() => _HomeSteperCardState();
}

class _HomeSteperCardState extends State<HomeSteperCard> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Container(
            decoration: BoxDecoration(
                color: tWhite, borderRadius: BorderRadius.circular(8)),
            child: Column(
              children: [
                Container(
                  width: isTab(context) ? 50.w : 60.w,
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  decoration: BoxDecoration(
                      border: Border.all(
                          color: widget.routeDetails['status'] == STATUS_LEFT
                              ? Colors.green
                              : tGray,
                          width: widget.routeDetails['status'] == STATUS_LEFT ||
                                  widget.routeDetails['status'] ==
                                      STATUS_NEXT_STOP
                              ? 3
                              : 2),
                      color: tWhite,
                      borderRadius: BorderRadius.circular(8)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: isTab(context) ? 0.6.h : 0.6.h,
                      ),
                      Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.only(
                                  left: 20, right: 20, top: 5, bottom: 5),
                              decoration: BoxDecoration(
                                  color: widget.routeDetails['status'] ==
                                          STATUS_LEFT
                                      ? Colors.green
                                      : tWhite,
                                  border: Border.all(
                                    color: widget.routeDetails['status'] ==
                                            STATUS_LEFT
                                        ? tWhite
                                        : tBlack,
                                  ),
                                  borderRadius: BorderRadius.circular(10)),
                              height: isTab(context) ? 4.h : 4.h,
                              width: isTab(context) ? 40.w : 50.w,
                              child: Text(
                                widget.routeDetails['point_name'].toUpperCase(),
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: widget.routeDetails['status'] ==
                                            STATUS_LEFT
                                        ? tWhite
                                        : tBlack,
                                    fontSize: isTab(context) ? 8.sp : 8.sp),
                              ),
                            ),
                          ]),

                      SizedBox(
                        height: isTab(context) ? 20 : 20,
                      ),
                      widget.routeDetails['status'] == STATUS_COMPLETED
                          ? Center(
                              child: Container(
                              width: isTab(context) ? 20.w : 30.w,
                              alignment: Alignment.center,
                              padding: EdgeInsets.only(
                                  left: 10, right: 10, top: 5, bottom: 5),
                              decoration: BoxDecoration(
                                  color: tWhite,
                                  border:
                                      Border.all(color: tredcolor, width: 2),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Text('Bus Left',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: tredcolor,
                                      fontSize: 10.sp)),
                            ))
                          : widget.routeDetails['status'] == STATUS_LEFT
                              ? Center(
                                  child: Container(
                                  width: isTab(context) ? 20.w : 30.w,
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.only(
                                      left: 10, right: 10, top: 5, bottom: 5),
                                  decoration: BoxDecoration(
                                      color: tWhite,
                                      border: Border.all(
                                          color: Colors.green, width: 2),
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Text('Bus Reached',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green,
                                          fontSize: 10.sp)),
                                ))
                              : Center(
                                  child: Container(
                                  width: isTab(context) ? 20.w : 30.w,
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.only(
                                      left: 10, right: 10, top: 5, bottom: 5),
                                  decoration: BoxDecoration(
                                      color: tWhite,
                                      border:
                                          Border.all(color: tBlack, width: 2),
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Text('Upcoming',
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: tBlack,
                                          fontSize: 10.sp)),
                                )),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Reached Time :',
                            style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: tBlack,
                                fontSize: 8.sp),
                          ),
                          SizedBox(
                            width: isTab(context) ? 4 : 4,
                          ),
                          Text(
                            widget.routeDetails['bus_status']
                                        ['bus_reached_time'] !=
                                    null
                                ? Estu.timeFormater(DateTime.parse(
                                    widget.routeDetails['bus_status']
                                        ['bus_reached_time']))
                                : 'Not Yet',
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: tBlack,
                                fontSize: 9.sp),
                          ),
                          SizedBox(
                            height: isTab(context) ? 5 : 5,
                          ),

                          // Text(
                          //   // '',
                          //   widget.routeDetails.busStatus.busReachedTime
                          //       .toString(),
                          //   style: TextStyle(
                          //       fontWeight: FontWeight.bold,
                          //       color: widget.routeDetails['status'] == STATUS_LEFT
                          //           ? tWhite
                          //           : tBlack,
                          //       fontSize: isTab(context) ? 8.sp : 8.sp),
                          // ),
                        ],
                      ),
                      SizedBox(
                        height: isTab(context) ? 0.4.h : 0.4.h,
                      ),
                      // widget.routeDetails.busStatus.busLeftTime == null
                      //     ? Text('')
                      //     :
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '                   Left : ',
                            style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: tBlack,
                                fontSize: 8.sp),
                          ),
                          SizedBox(
                            width: isTab(context) ? 4 : 4,
                          ),
                          Text(
                            widget.routeDetails['bus_status']
                                        ['bus_left_time'] !=
                                    null
                                ? Estu.timeFormater(DateTime.parse(
                                    widget.routeDetails['bus_status']
                                        ['bus_left_time']))
                                : 'Not Yet',
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: tBlack,
                                fontSize: 9.sp),
                          ),
                        ],
                      ),

                      SizedBox(
                        height: isTab(context) ? 0.6.h : 0.6.h,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
