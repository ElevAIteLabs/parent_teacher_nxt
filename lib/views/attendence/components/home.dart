import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../api_services/userApi.dart';
import '../../../constants/constants.dart';
import '../../../responsive.dart';

class Home extends StatefulWidget {
  const Home({Key? key, this.studentDetails, this.busCalenderbyId})
      : super(key: key);
  final studentDetails;
  final busCalenderbyId;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var res;
  var busDetailsbyId;
  var busDetailsbyIdResNOK;
  var studentAttendenceDetails;
  var busCalenderbyId;
  var busCalenderbyIdResNOK;

  // fetchStudentBusCalenderById() async {
  //   res = await PartnerProvider().busStudentCalender(
  //     context,
  //     widget.studentDetails[0]['studentHasBuses']['student_id'].toString(),
  //     widget.studentDetails[0]['studentHasBuses']['bus_id'].toString(),
  //   );
  //   if (res != null && res['status'] == 'OK') {
  //     setState(() {
  //       studentAttendenceDetails = res['details'];

  //       print('busDetailsbyId....>>>>>>>>>');
  //     });
  //   } else {
  //     setState(() {
  //       busCalenderbyIdResNOK = res['status'];
  //     });
  //   }
  // }

  fetchStudentBusCalenderById() async {
    res = await UserAPI().getBusStudentCalender(
      context,
      widget.studentDetails['student_id'].toString(),
      widget.studentDetails['studentHasBuses']['bus_id'].toString(),
    );
    if (res != null && res['status'] == 'OK') {
      setState(() {
        studentAttendenceDetails = res['details'];

        print('busDetailsbyId....>>>>>>>>>');
      });
    } else {
      setState(() {
        busCalenderbyIdResNOK = res['status'];
      });
    }
  }

  void initState() {
    fetchStudentBusCalenderById();

    // fectVechileDetails();
    // TODO: implement initState
    super.initState();
  }

  Widget build(BuildContext context) {
    return busCalenderbyIdResNOK == 'NOK'
        ? Center(
            child: Container(
                height: 14.h, child: Text('student_data_not_found'.tr)),
          )
        : studentAttendenceDetails == null
            ? Center(
                child: Container(
                  height: 14.h,
                  child: SpinKitThreeBounce(
                    color: tPrimaryColor,
                    size: 30.0,
                  ),
                ),
              )
            : Scaffold(
                backgroundColor: tWhite,
                body: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  child: ListView.builder(
                      itemCount: 2,
                      shrinkWrap: true,
                      physics: ScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      itemBuilder: (BuildContext Context, int index) {
                        // var addressList = snapshot.data!.details[index];
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              // studentAttendenceDetails['student_status'] ==
                              student_status_picked == 1
                                  ? 'Picked'
                                  :
                                  // : studentAttendenceDetails[
                                  //             'student_status'] ==
                                  student_status_reached == 1
                                      ? 'reached'.tr
                                      : 'unavailable'.tr,
                              style: TextStyle(
                                  color: tBlack,
                                  fontSize: isTab(context) ? 9.sp : 12.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              width: student_status_picked == 1
                                  ? 15.w
                                  : student_status_reached == 2
                                      ? 11.3.w
                                      : 11.w,
                            ),
                            Column(
                              children: [
                                SizedBox(
                                  height: index == 0 ? 0.7.h : 0,
                                ),
                                Container(
                                  height: 15,
                                  width: 15,
                                  decoration: BoxDecoration(
                                      color: tPrimaryColor,
                                      border: Border.all(
                                          color: Colors.green.withOpacity(0.9),
                                          width: 2),
                                      borderRadius: BorderRadius.circular(40)),
                                ),
                                index == 3
                                    ? Container()
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            width: 3,
                                            height: index == 0
                                                ? 16.h
                                                : index == 1
                                                    ? 0.h
                                                    : 0.h,
                                            color: tPrimaryColor,
                                          )
                                        ],
                                      )
                              ],
                            ),
                            SizedBox(
                              width: 7.w,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  index == 0
                                      ? '08:00 AM'
                                      : index == 1
                                          ? '08:00 AM'
                                          : '08:00 PM',
                                  style: TextStyle(
                                    color: tGray,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(
                                  height: 0.5.h,
                                ),
                                Text(
                                  studentAttendenceDetails[
                                              'student_picked_up_point'] ==
                                          student_status_picked
                                      ? studentAttendenceDetails[
                                              'student_picked_up_point']
                                          .toString()
                                      : student_status_reached == 2
                                          ? 'at School'
                                          : 'Ayyappa Society, Madhapur',
                                  style: TextStyle(
                                      color: tGray,
                                      fontSize: isTab(context) ? 7.sp : 10.sp,
                                      fontWeight: FontWeight.w500),
                                )
                              ],
                            )
                          ],
                        );
                      }),
                ),
              );
  }
}
