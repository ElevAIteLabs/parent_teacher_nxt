import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../api_services/userApi.dart';
import '../../../constants/constants.dart';
import '../../../responsive.dart';

class School extends StatefulWidget {
  const School({Key? key, this.studentDetails, this.busCalenderbyId})
      : super(key: key);
  final studentDetails;
  final busCalenderbyId;

  @override
  State<School> createState() => _SchoolState();
}

class _SchoolState extends State<School> {
  var res;
  var busDetailsbyId;
  var busDetailsbyIdResNOK;

  var busCalenderbyId;
  var busCalenderbyIdResNOK;
  fetchStudentBusCalenderById() async {
    res = await UserAPI().getBusStudentCalender(
        context,
        widget.studentDetails['studentHasBuses']['bus_id'].toString(),
        widget.studentDetails['id'].toString());
    if (res != null && res['status'] == 'OK') {
      setState(() {
        busCalenderbyId = res['details'];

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
    return Scaffold(
      backgroundColor: tWhite,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 3.h), //12  7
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
                    student_status_left == 3
                        ? 'Left'
                        : student_status_dropped == 4
                            ? 'Dropped'
                            : '',
                    style: TextStyle(
                        color: tBlack,
                        fontSize: isTab(context) ? 9.sp : 12.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(
                    width: student_status_left == 3
                        ? 15.w
                        : student_status_dropped == 4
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
                                color: Colors.green.withOpacity(0.9), width: 2),
                            borderRadius: BorderRadius.circular(40)),
                      ),
                      index == 3
                          ? Container()
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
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
                    width: 4.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student_status_left == 3
                            ? '08:00 AM'
                            : student_status_dropped == 4
                                ? '08:00 AM'
                                : '08:00 PM',
                        style: TextStyle(
                            color: tGray,
                            fontSize: isTab(context) ? 9.sp : 12.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        height: 0.5.h,
                      ),
                      Text(
                        student_status_picked == 1
                            ? 'Ayyappa Society, Madhapu'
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
