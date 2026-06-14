import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/utils.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';

import 'package:sizer/sizer.dart';

import '../../../api_services/teacherApiServices/userApi.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../globalFuctions/globalAppbar.dart';
import '../../../responsive.dart';
import 'componants/selectclassbottomsheet.dart';

class SelectClassPage extends StatefulWidget {
  const SelectClassPage({Key? key}) : super(key: key);

  @override
  State<SelectClassPage> createState() => _SelectClassPageState();
}

class _SelectClassPageState extends State<SelectClassPage> {
  final List<String> boxItems = [
    "1",
    "2",
    "3",
    "4",
  ]; // You can replace this with your dynamic data.
  late int selectedIdx;
  @override
  @override
  void initState() {
    super.initState();
    selectedIdx = -1; // Initialize to no selection
    getTeacherClass();
  }

  var classData;
  var classNOK;
  getTeacherClass() async {
    var response = await UserAPI().getTeacherClass(context);
    if (response['status'] == 'OK') {
      setState(() {
        classData = response["detail"];
      });
      log("CLASS DATA ${response["detail"].toString()}");
    } else {
      setState(() {
        classNOK = response["status"];
        log("CLASS NOK ${response.toString()}");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: tBackgraundColor,
        appBar: globalAppBar(context, 'select_class'.tr),
// AppBar(

//  scrolledUnderElevation: 0.0,
//           backgroundColor: Colors.white,
//           centerTitle: false,
//           // leadingWidth: 25,

//           titleSpacing: 0,
//           title: Text(
//             "Select Class",
//             style: TextStyle(
//                 fontSize: isTab(context) ? 12.sp : 14.sp,
//                 color: Colors.black,
//                 fontWeight: FontWeight.w600),
//           ),
//           leading: GestureDetector(
//             onTap: () {
//               Estu.navigateBack(context);
//             },
//             child: Container(
//               margin: EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(4),
//                   border: Border.all(color: tGray, width: 1)),
//               child: Icon(
//                 Icons.keyboard_arrow_left,
//                 color: tBlack,
//                 size: isTab(context) ? 20 : 30,
//               ),
//             ),
//           ),
//           // leading: IconButton(
//           //     onPressed: () {
//           //       Estu.navigateBack(context);
//           //     },
//           //     icon:     Icon(
//           //     Icons.keyboard_arrow_left,
//           //     color: tBlack,
//           //     size: isTab(context) ? 20 : 30,
//           //   ),),
//         ),
        body: classData == null
            ? classNOK == 'NOK'
                ? Center(
                    child: Lottie.asset(
                      Images.NO_DATA_LOTTIE,
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 15),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        // childAspectRatio: 1.7,
                        // crossAxisCount: 2,
                        // mainAxisSpacing: 10,
                        // crossAxisSpacing: 8,
                        childAspectRatio: 01 / 0.7,
                        crossAxisCount:isTab(context)?3: 2, // Number of boxes in each row
                        crossAxisSpacing: 15.0,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: 4,
                      itemBuilder: (BuildContext context, int index) {
                        return Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Container(
                            // height: 12.h,
                            // width: 50.w,
                            decoration: BoxDecoration(
                              boxShadow: [tBoxShadow],
                              color: tWhite,
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                          ),
                        );
                      },
                    ),
                  )
            : Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 01 / 0.7,
                         crossAxisCount:isTab(context)?3: 2,  // Number of boxes in each row
                    crossAxisSpacing: 15.0, // Horizontal spacing between boxes
                    // mainAxisSpacing: 8.0, // Vertical spacing between boxes
                  ),
                  itemCount: classData.length,
                  itemBuilder: (BuildContext context, int index) {
                    var data = classData[index];
                    return GestureDetector(
                      onTap: () {
                        log("PRINTING ID ${data["id"].toString()}");

                        setState(() {
                          selectedIdx = index;
                          print(index);
                          showSelectSectionBottomSheet(data["id"].toString());
                        });
                      },
                      child: Container(
                        margin:
                            EdgeInsets.symmetric(horizontal: 0, vertical: 10),
                        decoration: BoxDecoration(
                          boxShadow: [tCardShadow],
                          color: selectedIdx == index ? tgreen : Colors.white,
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: Center(
                            child: RichText(
                          text: TextSpan(children: [
                            TextSpan(
                                text: data["title"].toString(),
                                style: TextStyle(
                                    color: selectedIdx == index
                                        ? Colors.white
                                        : Colors.black,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp)),
                          ]),
                        )),
                      ),
                    );
                  },
                ),
              ));
  }

  showSelectSectionBottomSheet(id) {
    return showModalBottomSheet(
      // isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (ctx) {
        return Selectclassbottomsheet(
          id: id,
        );
      },
    );
  }
}
