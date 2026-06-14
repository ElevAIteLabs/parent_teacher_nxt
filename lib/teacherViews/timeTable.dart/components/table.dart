// import 'package:badges/badges.dart';
// import 'package:NXT_School_managment_teacher_parent/api_services/SubscriptionApi.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/orderStatusConstants.dart';
// import 'package:NXT_School_managment_teacher_parent/models/subscriptionOrdersCalenderbyDate.dart';
// import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:flutter/material.dart';
// import 'package:cell_calendar/cell_calendar.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sizer/sizer.dart';

// class SubscriptionCalendarView extends StatefulWidget {
//   const SubscriptionCalendarView({Key? key});

//   @override
//   State<SubscriptionCalendarView> createState() =>
//       _SubscriptionCalendarViewState();
// }

// class _SubscriptionCalendarViewState extends State<SubscriptionCalendarView> {
//   final today = DateTime.now();

//   @override
//   void initState() {
//     getOrders();
//     // ignore: todo
//     // TODO: implement initState
//     super.initState();
//   }


//   var res;
//   var subOrders;
//   getOrders() async {
//     res = await SubscriptionApi().getCalendarView(context);
//     print(res);
//     if (res['status'] == 'OK') {
//       setState(() {
//         //  disableDates = res['disable_dates'];
//         subOrders = res['details'];
//         // List<dynamic>.from(res['details'].map((x) => CalendarEvent(
//         //       eventDate: x['delivery_date'],
//         //       eventName: x['id'],
//         //     )));

//         print(subOrders.toString());

//         //  disableDates = jsonDecode(res['disable_dates']).map((l) => DateTime(l[0], l[1], l[2])).toList();
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//        appBar: AppBar(
   

//         title: Text("Scheduled orders calender"),
//       ),
//       body: subOrders == null
//           ? Center(child: CircularProgressIndicator())
//           : CellCalendar(
//               events: [
//                   ...List.generate(subOrders.length, (index) {
//                     return CalendarEvent(
//                       eventName: "# " + subOrders[index]['id'].toString(),
//                       eventDate: DateTime.parse(
//                           subOrders[index]['delivery_date'].toString()),
//                       eventBackgroundColor: subOrders[index]['status'] == 1
//                           ? Colors.green
//                           : Colors.red,
//                     );
//                   }),
//                   // CalendarEvent(
//                   //   eventName: "New iPhone",
//                   //   eventDate: today.add(Duration(days: -2)),
//                   //   eventBackgroundColor: Colors.black,
//                   // ),
//                   // CalendarEvent(
//                   //   eventName: "Another event",
//                   //   eventDate: today.add(Duration(days: -2)),
//                   //   eventBackgroundColor: Colors.red,
//                   // ),
//                   //     CalendarEvent(eventName: "Event 2",eventDate: today.add(Duration(days: 3))),
//                 ],
//               onCellTapped: (date) async {
//                 SharedPreferences storage =
//                     await SharedPreferences.getInstance();
//                 storage.setString('slotBookingDate', date.toString());
//                 var subcriptiuonCalender = SubscriptionApi()
//                     .getSubscriptionOrderCalenderByDate(context);
//                 print("$date is tapped !");
//                 showMaterialModalBottomSheet(
//                   context: context,
//                   builder: (context) => SingleChildScrollView(
//                     controller: ModalScrollController.of(context),
//                     child: Container(
//                       child:
//                           FutureBuilder<SubscriptionOrdersCalenderByDateModel>(
//                         future: subcriptiuonCalender,
//                         builder: (context, snapshot) {
//                           if (snapshot.connectionState !=
//                               ConnectionState.done) {
//                             return Column(
//                               children: [
//                                 Container(
//                                   height: 130,
//                                   child: SpinKitThreeBounce(
//                                     color: tPrimaryColor,
//                                     size: 30.0,
//                                   ),
//                                 )
//                               ],
//                             );
//                           }
//                           if (snapshot.hasError) {
//                             print(snapshot.error.toString());
//                           }
//                           if (snapshot.hasData) {
//                             return ListView.builder(
//                                 physics: ScrollPhysics(),
//                                 shrinkWrap: true,
//                                 itemCount: snapshot.data!.details.length,
//                                 itemBuilder: (BuildContext context, int index) {
//                                   var calenderList =
//                                       snapshot.data!.details[index];
//                                   return Padding(
//                                     padding: EdgeInsets.symmetric(
//                                         horizontal: 10, vertical: 10),
//                                     child: Container(
//                                       padding: EdgeInsets.symmetric(
//                                           horizontal: 10, vertical: 5),
//                                       decoration: BoxDecoration(
//                                         color: tWhite,
//                                         boxShadow: [tBoxShadow],
//                                         borderRadius: BorderRadius.circular(10),
//                                       ),
//                                       child: Row(children: [
//                                         Container(
//                                           width: isTab(context) ? 120 : 80,
//                                           height: isTab(context) ? 120 : 80,
//                                           decoration: BoxDecoration(
//                                             color: tlightGray,
//                                             image: DecorationImage(
//                                               image: NetworkImage(
//                                                   calenderList.item.image),
//                                               fit: BoxFit.cover,
//                                             ),
//                                             borderRadius: BorderRadius.all(
//                                                 Radius.circular(10.0)),
//                                           ),
//                                         ),
//                                         Expanded(
//                                             child: Padding(
//                                           padding: EdgeInsets.symmetric(
//                                               horizontal: 5),
//                                           child: Column(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceAround,
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               Row(
//                                                 children: [
//                                                   Text(
//                                                     calenderList.item.name
//                                                         .toString(),
//                                                     style: TextStyle(
//                                                         fontWeight:
//                                                             FontWeight.w600,
//                                                         color: tBlack,
//                                                         fontSize: isTab(context)
//                                                             ? 10.sp
//                                                             : 10.sp),
//                                                   ),
//                                                   Spacer(),
//                                                   Badge(
//                                                     padding:
//                                                         EdgeInsets.symmetric(
//                                                             horizontal: 10,
//                                                             vertical: 5),
//                                                     badgeColor: StatusConstants
//                                                         .getSubscriptionStatusColor(
//                                                             calenderList
//                                                                 .status),
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             4),
//                                                     shape: BadgeShape.square,
//                                                     badgeContent: Text(
//                                                       StatusConstants
//                                                           .getSubscriptionOrders(
//                                                               calenderList
//                                                                   .status),
//                                                       style: TextStyle(
//                                                           color: tWhite,
//                                                           fontSize: 8.sp,
//                                                           fontWeight:
//                                                               FontWeight.bold),
//                                                     ),
//                                                   )
//                                                 ],
//                                               ),
//                                               SizedBox(
//                                                 height: 3,
//                                               ),
//                                               Row(
//                                                 children: [
//                                                   Text(
//                                                     'Order id: ',
//                                                     style: TextStyle(
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         color: tBlack,
//                                                         fontSize: isTab(context)
//                                                             ? 8.sp
//                                                             : 10.sp),
//                                                   ),
//                                                   Text(
//                                                     '#' +
//                                                         calenderList
//                                                             .subscriptionOrderItemId
//                                                             .id
//                                                             .toString(),
//                                                     style: TextStyle(
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         color: tBlack,
//                                                         fontSize: isTab(context)
//                                                             ? 10.sp
//                                                             : 12.sp),
//                                                   ),
//                                                 ],
//                                               ),
//                                               SizedBox(
//                                                 height: 3,
//                                               ),
//                                               Row(
//                                                 children: [
//                                                   Text(
//                                                     'Qty: ' +
//                                                         calenderList
//                                                             .subscriptionOrderItemId
//                                                             .qty
//                                                             .toString(),
//                                                     style: TextStyle(
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         color: tBlack,
//                                                         fontSize: isTab(context)
//                                                             ? 10.sp
//                                                             : 12.sp),
//                                                   ),
//                                                   Spacer(),
//                                                   Text(
//                                                     currencySymbol +
//                                                         calenderList
//                                                             .subscriptionOrderItemId
//                                                             .amount
//                                                             .toString(),
//                                                     style: TextStyle(
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         color: tBlack,
//                                                         fontSize: isTab(context)
//                                                             ? 10.sp
//                                                             : 12.sp),
//                                                   ),
//                                                 ],
//                                               ),
//                                             ],
//                                           ),
//                                         )),
//                                       ]),
//                                     ),
//                                   );
//                                 });
//                           } else {
//                             return Align(
//                                 alignment: Alignment.center,
//                                 child: Text(
//                                   'No data found',
//                                   style: TextStyle(
//                                       fontSize: isTab(context) ? 10.sp : 8.sp),
//                                 ));
//                           }
//                         },
//                       ),
//                     ),
//                   ),
//                 );
//               }),
//     );
//   }
// }

// class CalenderView {
//   CalenderView({
//     required this.eventName,
//     required this.eventDate,
//     this.eventBackgroundColor = Colors.blue,
//     this.eventTextColor = Colors.white,
//     this.eventID,
//   });

//   final String eventName;
//   final DateTime eventDate;
//   final String? eventID;
//   final Color eventBackgroundColor;
//   final Color eventTextColor;
// }
