import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';
 
import 'package:NXT_School_managment_teacher_parent/teacherViews/myProfile/components/markSheetExpansionTile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_shimmer/flutter_shimmer.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../api_services/teacherApiServices/profileApi.dart';
import '../../constants/imageConstant.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../responsive.dart';
import '../lockout/lockoutpage.dart';
import 'components/basicIndformation.dart';
import 'components/contactInformatin.dart';

class MyProfile extends StatefulWidget {
  MyProfile({Key? key, required this.isFromTeacher, this.studentId});
  final bool isFromTeacher;
  final studentId;
  @override
  State<MyProfile> createState() => _MyProfileState();
}

class _MyProfileState extends State<MyProfile> {
  var teacherDetails;
  var responce;
  var resNOK;
  fetchTeacherDetails() async {
    var responce = await ProfileApi().teacherProfile(context);
    if (responce != null && responce['status'] == 'OK') {
      setState(() {
        teacherDetails = responce['details'];
        print("hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh");
        print(teacherDetails);
        print("hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh");
        // debugPrint('print(teacherDetails);: $print(teacherDetails);');
      });
    } else {
      setState(() {
        resNOK = responce['status'];
        print(resNOK);
      });
    }
  }

  void initState() {
    fetchTeacherDetails();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackgraundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: tWhite,
        title: Text(
          'My Profile',
          style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: isTab(context) ? 12.sp : 15.sp,
              fontWeight: FontWeight.w700),
        ),
       
      ),
      body: resNOK == "NOK"
          ? Center(child: Text('Profile Details not available at this time'))
          : SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: tWhite,
                        boxShadow: [tBoxShadow]),
                    child: Column(
                      children: [
                        teacherDetails == null
                            ? ProfileShimmer()
                            : Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 1.5.h, horizontal: 3.w),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: tPrimaryColor.withOpacity(0.1),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      backgroundImage: NetworkImage(
                                          teacherDetails['profile_image']),
                                      radius: 35,
                                    ),
                                    SizedBox(
                                      width: isTab(context) ? 3.w : 3.w,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          teacherDetails['name'],
                                          style: GoogleFonts.nunito(
                                              color: tBlack,
                                              fontSize: isTab(context)
                                                  ? 11.sp
                                                  : 14.sp,
                                              fontWeight: FontWeight.w600),
                                        ),
                                        SizedBox(
                                          height:
                                              isTab(context) ? 0.8.h : 0.8.h,
                                        ),
                                        Text(
                                          "${teacherDetails['designation']}",
                                          style: GoogleFonts.nunito(
                                              color: tGray,
                                              fontSize:
                                                  isTab(context) ? 8.sp : 9.sp,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                        SizedBox(
                          height: isTab(context) ? 2.h : 2.h,
                        ),
                        teacherDetails == null
                            ? FittedBox(
                                fit: BoxFit.fill,
                                child: VideoShimmer(),
                              )
                            : BasicInformation(
                                isFromTeacher: widget.isFromTeacher,
                                basicInformationDetails: teacherDetails,
                              ),
                        SizedBox(
                          height: 2.h,
                        ),
                        teacherDetails == null
                            ? FittedBox(
                                fit: BoxFit.fill,
                                child: VideoShimmer(),
                              )
                            : ContactInformation(
                                ContactInformationdetails: teacherDetails,
                                isFromTeacher: widget.isFromTeacher,
                              ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: isTab(context) ? 28 : 16),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          vertical: isTab(context) ? 20 : 0),
                      decoration: BoxDecoration(
                          color: tPrimaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8)),
                      child: ListTile(
                        leading: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: tPrimaryColor, shape: BoxShape.circle),
                          child: Image.asset(
                            Images.LOGOUT,
                            scale: isTab(context) ? 1 : 3,
                          ),
                        ),
                        title: TextWidget(
                            text: 'logout'.tr,
                            fontWeight: FontWeight.w600,
                            color: tblackcolor,
                            fontSize: isTab(context) ? 10.sp : 12.sp),
                        onTap: () {
                          showModalBottomSheet(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(15.0),
                              ),
                            ),
                            backgroundColor: tWhite,
                            isDismissible: false,
                            context: context,
                            isScrollControlled: true,
                            builder: (context) => Padding(
                              padding: EdgeInsets.only(
                                  bottom:
                                      MediaQuery.of(context).viewInsets.bottom),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [Logoutpage()],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Container(
                  //     height: 130.h,
                  //     child: MarkSheetExpansionTile(
                  //       studentId: widget.studentId.toString(),
                  //     )),

                  // Card(
                  //   margin: EdgeInsets.all(16),
                  //   child: ExpansionTile(
                  //     title: Text(
                  //       '7th Class mark-sheet',
                  //       style: TextStyle(
                  //         color: tBlack,
                  //         fontSize: 16.sp,
                  //         fontFamily: 'Nunito',
                  //         fontWeight: FontWeight.w700,
                  //         height: 0,
                  //       ),
                  //     ),
                  //     children: [
                  //       ListTile(
                  //         title: Column(
                  //           children: [
                  //             Row(
                  //               mainAxisAlignment:
                  //                   MainAxisAlignment.spaceBetween,
                  //               children: [
                  //                 Text(
                  //                   'Annual Exam',
                  //                   style: TextStyle(
                  //                     color: Color(0xFF757575),
                  //                     fontSize: 12.sp,
                  //                     fontWeight: FontWeight.w500,
                  //                     height: 0,
                  //                   ),
                  //                 ),
                  //                 Text(
                  //                   'Total : 90%',
                  //                   textAlign: TextAlign.center,
                  //                   style: TextStyle(
                  //                     color: tBlack,
                  //                     fontSize: 16.sp,
                  //                     fontWeight: FontWeight.w700,
                  //                     height: 0,
                  //                   ),
                  //                 )
                  //               ],
                  //             )
                  //           ],
                  //         ),
                  //       ),
                  //       ListTile(
                  //         title: Text('Item 2'),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  // Card(
                  //   margin: EdgeInsets.all(16),
                  //   child: ExpansionTile(
                  //     title: Text(
                  //       '6th Class mark-sheet',
                  //       style: TextStyle(
                  //         color: tBlack,
                  //         fontSize: 20,
                  //         fontFamily: 'Nunito',
                  //         fontWeight: FontWeight.w700,
                  //         height: 0,
                  //       ),
                  //     ),
                  //     children: [
                  //       ListTile(
                  //         title: Text('Item 3'),
                  //       ),
                  //       ListTile(
                  //         title: Text('Item 4'),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
            ),
    );
  }
}
