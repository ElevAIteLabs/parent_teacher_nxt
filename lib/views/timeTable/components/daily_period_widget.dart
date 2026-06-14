import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DailyPeriodWidget extends StatefulWidget {
  const DailyPeriodWidget({
    Key? key,
  }) : super(key: key);

  @override
  State<DailyPeriodWidget> createState() => _DailyPeriodWidgetState();
}

class _DailyPeriodWidgetState extends State<DailyPeriodWidget> {
  int selectedIndex = 0;
  // ignore: unused_field
  var _selectedValue;
  Map<String, String> days = {
    "m": "31",
    "t": "01",
    "w": "02",
    "th": "03",
    "f": "04",
    "sa": "05",
    "su": "06",
  };
  @override
  Widget build(BuildContext context) {
    double _pageHeight = MediaQuery.of(context).size.height;
    double _pageWidth = MediaQuery.of(context).size.width;
    return Container(
      //  height: _pageHeight * 0.14,
      width: _pageWidth,
      // padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          DatePicker(
            DateTime.now(),
            height: _pageHeight * 0.14,
            initialSelectedDate: DateTime.now(),
            // fontSize: isTab(context) ? 10.sp : 12.sp,
            // fontWeight: FontWeight.w600,

            selectionColor: tPrimaryColor,
            selectedTextColor: Colors.white,
            onDateChange: (date) async {
              final SharedPreferences prefs =
                  await SharedPreferences.getInstance();
              print(date);
              await prefs.setString('filteDate', date.toString());
              // New date selected
              setState(() {
                _selectedValue = date;
              });
            },
          ),
        ],
      ),
    );
    //  Container(
    //   height: _pageHeight * 0.12,
    //   width: _pageWidth,
    //   padding: EdgeInsets.symmetric(vertical: 0.8.h, horizontal: 10.w),
    //   decoration: BoxDecoration(
    //     color: tWhite,
    //     boxShadow: [tBoxShadow],
    //   ),
    //   alignment: Alignment.center,
    //   child: Center(
    //     child:
    //     ListView.separated(
    //         physics: BouncingScrollPhysics(),
    //         scrollDirection: Axis.horizontal,
    //         itemBuilder: (context, index) {
    //           return GestureDetector(
    //             onTap: () {
    //               setState(() {
    //                 selectedIndex = index;
    //               });
    //             },
    //             child:
    //             Column(
    //                   mainAxisAlignment: MainAxisAlignment.spaceAround,
    //                   children: <Widget>[
    //                     DatePicker(
    //                       DateTime.now(),
    //                       initialSelectedDate: DateTime.now(),
    //                       selectionColor: Colors.black,
    //                       selectedTextColor: Colors.white,
    //                       onDateChange: (date) {
    //                         // New date selected
    //                         setState(() {
    //                           _selectedValue = date;
    //                         });
    //                       },
    //                     ),
    //                   ],
    //               )

    //             // Column(
    //             //   mainAxisAlignment: MainAxisAlignment.spaceAround,
    //             //   children: [
    //             //     Text(
    //             //       "${days.keys.toList()[index]}".tr,
    //             //       style: TextStyle(
    //             //           color: tBlack,
    //             //           fontSize: isTab(context) ? 10.sp : 12.sp,
    //             //           fontWeight: FontWeight.w600),
    //             //     ),
    //             //     SizedBox(height: 0.4.h),
    //             //     Container(
    //             //       padding: EdgeInsets.all(0.8.h),
    //             //       decoration: BoxDecoration(
    //             //         color: index == selectedIndex ? tPrimaryColor : null,
    //             //         shape: BoxShape.circle,
    //             //       ),
    //             //       child: Text(
    //             //         "${days.values.toList()[index]}",
    //             //         style: TextStyle(
    //             //             color: index == selectedIndex ? tWhite : tBlack,
    //             //             fontSize: isTab(context) ? 9.sp : 11.sp,
    //             //             fontWeight: FontWeight.w600),
    //             //       ),
    //             //     )
    //             //   ],
    //             // ),
    //           );
    //         },
    //         separatorBuilder: (context, index) {
    //           return SizedBox(width: 4.w);
    //         },
    //         itemCount: days.length),
    //   ),
    // );
  }
}
