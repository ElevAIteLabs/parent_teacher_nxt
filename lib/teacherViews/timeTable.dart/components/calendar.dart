
// import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';


// import 'package:NXT_School_managment_teacher_parent/responsive.dart';


// import 'package:flutter/material.dart';

// import 'package:sizer/sizer.dart';




// class Calendar extends StatefulWidget {
//   const Calendar({Key? key}) : super(key: key);

//   @override
//   State<Calendar> createState() => _CalendarState();
// }

// class _CalendarState extends State<Calendar> {
//   ScrollController scrollController = ScrollController();
//   DateTime selectedDate = DateTime.now(); // TO tracking date

//   int currentDateSelectedIndex = 0; //For Horizontal Date
//   var selectedIndex;

  

//   List<String> listOfDays = [
//     "M",
//     "T",
//     "W",
//     "Th",
//     "F",
//     "Sa",
//     "Su",
//   ];
//   List<String> date = [
//     "31",
//     "01",
//     "02",
//     "03",
//     "04",
//     "05",
//     "06",
//   ];
//   var slotBookingDate = DateTime.now();
  
// var choose;
//   @override
//   Widget build(BuildContext context) {
   
//     return SingleChildScrollView(
//           child: Column(
//             children: [
//               Container(
//                 padding:
//                      EdgeInsets.symmetric( vertical: 5),
//                   decoration: BoxDecoration(
//                     color: tWhite,
//                     boxShadow: [tBoxShadow]
//                   ),
//                   height: isTab(context) ? 25.h : 80,
//                   child: ListView.separated(
//                       separatorBuilder: (BuildContext context, int index) {
//                         return SizedBox(width: 10);
//                       },
//                       itemCount: listOfDays.length,
//                       controller: scrollController,
//                       scrollDirection: Axis.horizontal,
//                       itemBuilder: (BuildContext context, int index) {
//                         return InkWell(
//                           onTap: ()  {
//                             // _data.getUpdatedIndexValue(index);
//                              setState(() {
//                                choose=index;
//                              });
                          
//                           },
//                           child: Container(
//                             child: Container(
//                               height: isTab(context) ? 10.h : 72,
//                               width: isTab(context) ? 8.h : 60,
//                               margin: EdgeInsets.only(top: 5),
//                               alignment: Alignment.center,
//                               decoration: BoxDecoration(
//                                   borderRadius:
//                                       BorderRadius.circular(3),
//                                   // boxShadow: [tBoxShadow],
//                                   color: tWhite),
//                               child: Column(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.center,
//                                 children: [
//                                   Text(
//                                     listOfDays[index],
//                                     style: TextStyle(
//                                         fontSize: isTab(context)
//                                             ? 8.sp
//                                             : 10.sp,
//                                         fontWeight: FontWeight.w600,
//                                         color:
//                                              tBlack),
//                                   ),
//                                   SizedBox(
//                                     height: 0.6.h,
//                                   ),
//                                   Container(
//                                     padding: EdgeInsets.all(6),
//                                     decoration: BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       color: choose==index?tPrimaryColor:tWhite
//                                     ),
//                                     child: Text(
//                                      date[index],
//                                       style: TextStyle(
//                                           fontSize: isTab(context)
//                                               ? 9.sp
//                                               : 11.sp,
//                                           fontWeight: FontWeight.w500,
//                                           color:choose==index?tWhite:tBlack),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     height: 5,
//                                   ),
                                 
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       })),
//               SizedBox(height: 5),
              
//             ],
//           ),
//         );
//   }
// }
