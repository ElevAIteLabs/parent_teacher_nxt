import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
// import 'package:timeline_list/timeline.dart';
// import 'package:timeline_list/timeline_model.dart';
import 'package:timeline_tile/timeline_tile.dart';

import '../../../constants/imageConstant.dart';
import 'homestepercard.dart';

class Steper extends StatefulWidget {
  const Steper({Key? key, this.routeDetails}) : super(key: key);
  final routeDetails;

  @override
  State<Steper> createState() => _SteperState();
}

class _SteperState extends State<Steper> {
  @override
  // var status = 0;
  Widget build(BuildContext context) {
    return Container(
        child: TimelineTile(
      beforeLineStyle: LineStyle(
        color: tPrimaryColor,
      ),
      isLast: false,
      afterLineStyle: LineStyle(color: tPrimaryColor),
      hasIndicator: true,
      startChild: widget.routeDetails['status'] == STATUS_LEFT
          ? Container(
              height: isTab(context) ? 6.h : 6.h,
              width: isTab(context) ? 25.w : 25.w,
              child: Image.asset(
                Images.SCHOOLBUS,
              ))
          : Container(),
      indicatorStyle: IndicatorStyle(
        indicator: widget.routeDetails['status'] == STATUS_LEFT
            ? Container(
                child: Icon(Icons.circle, color: tPrimaryColor, size: 14),
              )
            : Container(),
        color: widget.routeDetails['status'] == 4 ||
                widget.routeDetails['status'] == 2 ||
                widget.routeDetails['status'] == 0
            ? tPrimaryColor
            : tGray,
      ),
      // indicatorStyle: ,
      alignment: TimelineAlign.manual,
      lineXY: 0.15,
      // beforeLineStyle: LineStyle(
      //   color: widget.routeDetails['status'] == STATUS_COMPLETED ||
      //           widget.routeDetails['status'] == STATUS_LEFT ||
      //           widget.routeDetails['status'] == STATUS_REACH
      //       ? tPrimaryColor
      //       : tGray,
      // ),
      // afterLineStyle: LineStyle(
      //   color: widget.routeDetails['status'] == STATUS_COMPLETED ||
      //           widget.routeDetails['status'] == STATUS_LEFT ||
      //           widget.routeDetails['status'] == STATUS_REACHED
      //       ? tPrimaryColor
      //       : tGray,
      // ),
      // hasIndicator: true,
      // indicatorStyle: IndicatorStyle(
      //   color: widget.routeDetails['status'] == STATUS_NEXT_STOP ||
      //           widget.routeDetails['status'] == STATUS_COMPLETED ||
      //           widget.routeDetails['status'] == STATUS_LEFT ||
      //           widget.routeDetails['status'] == STATUS_REACH
      //       ? tPrimaryColor
      //       : tGray,
      // ),
      // // indicatorStyle: ,
      // alignment: TimelineAlign.manual,
      // lineXY: 0.1,
      endChild: Padding(
        padding: EdgeInsets.all(10),
        child: HomeSteperCard(routeDetails: widget.routeDetails),
      ),
    )
        //         Timeline(
        //   shrinkWrap: true,

        //   // physics: s,
        //   children: <TimelineModel>[
        //     TimelineModel(
        //       Align(
        //           alignment: Alignment.centerLeft,
        //           child: HomeSteperCard(routeDetails: widget.routeDetails)),
        //       // icon: Icon(Icons.receipt, color: Colors.white),
        //       iconBackground: tPrimaryColor,
        //     ),
        //     // TimelineModel(
        //     //   AddressCard(),
        //     //   // icon: Icon(Icons.android),
        //     //   iconBackground: tPrimaryColor,
        //     // ),
        //     // TimelineModel(

        //     //   Align(
        //     //     alignment: Alignment.centerLeft,
        //     //     child: beforereachedCard()),
        //     //   // icon: Icon(Icons.android),
        //     //   iconBackground: tPrimaryColor,
        //     // ),
        //     // TimelineModel(
        //     //   beforereachedCard(),
        //     //   // icon: Icon(Icons.android),
        //     //   iconBackground: tPrimaryColor,
        //     // ),
        //   ],
        //   position: TimelinePosition.Center,
        //   iconSize: 30,
        //   lineColor: tPrimaryColor,
        // )
        );
  }
}
