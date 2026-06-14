// ignore_for_file: prefer_const_constructors

import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/text_widget.dart';
import 'package:NXT_School_managment_teacher_parent/main.dart';
import 'package:NXT_School_managment_teacher_parent/providers/parentProvider.dart';
import 'package:NXT_School_managment_teacher_parent/views/bottomNavigationParent.dart';
// import 'package:NXT_School_managment_teacher_parent/views/homePage/homePage.dart';
// import 'package:NXT_School_managment_teacher_parent/views/languages/languages.dart';
// import 'package:NXT_School_managment_teacher_parent/views/settings/settings.dart';
// import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_shimmer/flutter_shimmer.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';
// import 'package:scrollview/scrollview.dart';
import '../../constants/constants.dart';
import '../../constants/imageConstant.dart';
import '../../globalWidgets/profileImage.dart';
import '../../responsive.dart';
// import '../attendence/attendence.dart';
// import '../attendence/studentAttendenceList.dart';
// import '../livetrack/livetrack.dart';
import '../../teacherViews/languages/languages.dart';
import '../logout/logout.dart';
import '../parentProfile/parentProfile.dart';
// import '../notification/notification.dart';
// import '../parentProfile/parentProfile.dart';
// import '../payfees/feesPaymentPage.dart';
// import '../studentprofile/studentprofile.dart';

class StudentCard extends StatefulWidget {
  const StudentCard({Key? key}) : super(key: key);

  @override
  State<StudentCard> createState() => _StudentCardState();
}

class _StudentCardState extends State<StudentCard> {
  var response;
  var studentDetails;
  var resNok;

  fetchStudentDetails() async {
    response = await UserAPI().getStudentDetails(context);

    if (response['status'] != null && response['status'] == 'OK') {
      setState(() {
        studentDetails = response['details'];
        print('studentDetails.......>>>>>>>>>');
        print(studentDetails);
      });
    } else {
      setState(() {
        resNok = response['status'];
      });
    }
  }

  var res;
  var parentedetails;
  var parentedetailsResNOK;

  fetchParentProfile() async {
    res = await UserAPI().getParentDetails(context);
    debugPrint(res.toString());
    if (res != null && res['status'] == 'OK') {
      setState(() {
        parentedetails = res['details'];

        print('parentedetails....>>>>>>>>>');
      });
    } else {
      setState(() {
        parentedetailsResNOK = res['status'];
      });
    }
  }

  var activeBannerRes;
  var nok;
  getActiveBannersDetails() async {
    var response = await UserAPI().getActiveBanners(context);

    if (response != null) {
      print('Response is not null');
      setState(() {
        activeBannerRes = response['banners'];
        print('activeBannerRes>>>>>>>>>$activeBannerRes');
      });
    } else {
      print('response>>>>>>>>>>$response');
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    fetchStudentDetails();
    fetchParentProfile();
    getActiveBannersDetails();
    FirebaseMessaging.instance.getInitialMessage();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null && !kIsWeb) {
        // addNotification(message.notification.title, message.notification.body,
        //     message.notification.android.imageUrl);
        flutterLocalNotificationsPlugin.show(
            notification.hashCode,
            notification.title,
            notification.body,
            NotificationDetails(
              android: AndroidNotificationDetails(
                channel!.id,
                channel!.name,
                // channel!.description,
                // TODO add a proper drawable resource to android, for now using
                //      one that already exists in example app.
                icon: 'launch_background',
              ),
            ));

        print('Message data: ${message.data}');
        if (message.notification != null) {
          print(
              'Message also contained a notification: ${message.notification}');
          print('onMessageOpenedApp --2');
        }
      }
    });

    super.initState();
  }
//experiment

  final List<String> completedListdemo = [
    'Completed Task 1',
    'Completed Task 2',
    'Completed Task 3',
    'Completed Task 4',
    'Completed Task 5'
  ];
  bool isCompletedList = true;
  Widget build(BuildContext context) {
    return Consumer<ParentProvider>(builder: (context, provider, _) {
      final parentProvider =
          Provider.of<ParentProvider>(context, listen: false);
      return WillPopScope(
        onWillPop: () {
          return Estu.willpopAlert(context);
        },
        child: Scaffold(
          backgroundColor: tWhite,
          body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(Images.Backgroundimg), fit: BoxFit.fill),
            ),
            child: Column(
              children: [
                AppBar(
                  scrolledUnderElevation: 0,
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  leadingWidth: 90,
                  leading: Container(
                  padding: EdgeInsets.only(left: 20),
                    height: 21,
                    width: 10,
                    child: Image.asset(
                      Images.Logo,
                      // scale: isTab(context) ? 3 : 2,
                    ),
                  ),
                  toolbarHeight: isTab(context) ? 80 : null,
                  automaticallyImplyLeading: false,

                  // title:
                  actions: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          GestureDetector(
                              onTap: () {
                                Estu.navigateTo(
                                    context, ChooseAppLanguageView());
                              },
                              child: Image.asset(
                                Images.TRANSLATE_ICON,
                                scale: isTab(context) ? 3 : 4,
                              )),
                          SizedBox(
                            width: 2.w,
                          ),
                          Container(
                            decoration: BoxDecoration(
                                color: tWhite,
                                borderRadius: BorderRadius.circular(10)),
                            width: isTab(context) ? 48 : 38,
                            child: PopupMenuButton<int>(
                              onSelected: (index) {
                                if (index == 0) {
                                  print('PROFILE>>>>>');
                                  Estu.navigateTo(context, ViewProfile());
                                }
                                // else if (index == 1) {
                                //   print('SETTINGS>>>>>');
                                //   Estu.navigateTo(context, Settings());
                                // }
                                else if (index == 1) {
                                  print('LOGOUT>>>>>');
                                  logoutBottomsheet(context);
                                }
                                setState(() {});
                              },

                              icon: parentedetails == null
                                   ? Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle)))
                                  : parentedetails['profile_image'] != null
                                      ? Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: tWhite, width: 1.5),
                                            boxShadow: [tBoxShadow],
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            image: DecorationImage(
                                                image: NetworkImage(
                                                    parentedetails[
                                                        'profile_image']),
                                                //   ),)
                                                fit: BoxFit.fill),

                                            // backgroundImage:
                                          ),
                                        )
                                      // CircleAvatar(
                                      //     backgroundImage: NetworkImage(
                                      //         parentedetails['profile_image']),
                                      //   )
                                      : Container(
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              image: DecorationImage(
                                                image:
                                                    AssetImage(Images.PROFILE),
                                              )),
                                          // backgroundImage:
                                        ),
                              tooltip: "  ",
                              // icon: Image.asset(Images.),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(8.0),
                                ),
                              ),
                              offset: Offset(20, 50),

                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: 0,
                                  child: Container(
                                    width: isTab(context) ? 30.w : 140,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Image.asset(
                                          Images.PROFILEICON,
                                          scale: isTab(context) ? 2.5 : 4,
                                        ),
                                        SizedBox(
                                            width:
                                                8), // Adds some space between the icon and the text
                                        TextWidget(
                                            text: "view_profile".tr,
                                            fontWeight: FontWeight.w600,
                                            fontSize:
                                                isTab(context) ? 10.sp : 12.sp),
                                      ],
                                    ),
                                  ),
                                ),

                                PopupMenuDivider(
                                  height: 0,
                                ),
                                // PopupMenuItem(
                                //   child: Text("settings".tr),
                                //   value: 2,
                                // ),
                                PopupMenuDivider(
                                  height: 0,
                                ),
                                // PopupMenuItem(
                                //   value: 1,
                                //   child: Container(
                                //     width: 140,
                                //     child: Row(
                                //       mainAxisAlignment: MainAxisAlignment.start,
                                //       mainAxisSize: MainAxisSize.min,
                                //       children: [
                                //         Image.asset(
                                //           Images.SETTINGG_ICON,
                                //           scale: 4,
                                //         ),
                                //         SizedBox(
                                //             width:
                                //                 8), // Adds some space between the icon and the text
                                //         Text("Settings".tr),
                                //       ],
                                //     ),
                                //   ),
                                // ),
                                PopupMenuDivider(
                                  height: 0,
                                ),
                                PopupMenuItem(
                                  value: 1,
                                  child: Container(
                                    width: isTab(context) ? 30.w : 140,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Image.asset(
                                          Images.LOGOUT_ICON,
                                          scale: isTab(context) ? 2.5 : 4,
                                        ),
                                        SizedBox(
                                            width:
                                                8), // Adds some space between the icon and the text
                                        TextWidget(
                                          text: "logout".tr,
                                          fontSize:
                                              isTab(context) ? 10.sp : 12.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    )
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,  // Space between the texts
                      children: [
                        SizedBox(
                          height: 2.h,
                        ),
                        Column(
                          children: [
                            activeBannerRes == null
                                || activeBannerRes!.isEmpty
                                ? Container(
                                    margin:
                                        EdgeInsets.symmetric(horizontal: 15),
                                    height: 175, // Height for the square box
                                    width: double
                                        .infinity, // Width for the square box
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Shimmer.fromColors(
                                      baseColor: Colors.grey[200]!,
                                      highlightColor: Colors.black.withOpacity(0.7)!,
                                      child: Center(
                                        child: Text(
                                          "Banner not available",
                                          style: TextStyle(
                                            fontSize:
                                                isTab(context) ? 10.sp : 12.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.grey[800],
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                  )
                                  :Container()
                                // : CarouselSlider.builder(
                                //     options: CarouselOptions(
                                //       autoPlayAnimationDuration:
                                //           Duration(milliseconds: 550),
                                //       height: 21.h,
                                //       viewportFraction: 1.0,
                                //       enlargeCenterPage: true,
                                //       enableInfiniteScroll: true,
                                //       autoPlay: true,
                                //     ),
                                //     itemCount: activeBannerRes.length,
                                //     itemBuilder: (ctx, index, realIndex) {
                                //       // Extracting image URL and banner URL from the activeBannerRes
                                //       String? imageUrl =
                                //           activeBannerRes[index]['image'];
                                //       String? bannerUrl = activeBannerRes[index]
                                //           [
                                //           'url']; // Assuming the URL is in 'url'

                                //       return Container(
                                //         decoration: BoxDecoration(
                                //           image: imageUrl != null &&
                                //                   imageUrl.isNotEmpty
                                //               ? DecorationImage(
                                //                   fit: BoxFit.fill,
                                //                   image: NetworkImage(imageUrl),
                                //                 )
                                //               : null, // No image fallback
                                //           color: imageUrl == null ||
                                //                   imageUrl.isEmpty
                                //               ? Colors.grey
                                //               : Colors.green.withOpacity(0.1),
                                //           borderRadius:
                                //               BorderRadius.circular(20),
                                //         ),
                                //         width: 90.w,
                                //         height: 12.h,
                                //         child: Column(
                                //           crossAxisAlignment:
                                //               CrossAxisAlignment.start,
                                //           mainAxisAlignment:
                                //               MainAxisAlignment.end,
                                //           children: [
                                //             // Conditionally showing the "Check Now" button only if the bannerUrl is not null or empty
                                //             if (bannerUrl != null &&
                                //                 bannerUrl.isNotEmpty)
                                //               Padding(
                                //                 padding: EdgeInsets.symmetric(
                                //                     horizontal: 24,
                                //                     vertical: 10),
                                //                 child: TextButton(
                                //                   style: ButtonStyle(
                                //                     shape: MaterialStateProperty
                                //                         .all<
                                //                             RoundedRectangleBorder>(
                                //                       RoundedRectangleBorder(
                                //                         borderRadius:
                                //                             BorderRadius
                                //                                 .circular(8),
                                //                       ),
                                //                     ),
                                //                     backgroundColor:
                                //                         MaterialStateProperty
                                //                             .all<Color>(
                                //                                 Colors.black),
                                //                     elevation:
                                //                         MaterialStateProperty
                                //                             .all<double>(2),
                                //                   ),
                                //                   onPressed: () async {
                                //                     // Checking if the URL can be launched
                                //                     if (await canLaunchUrl(
                                //                         Uri.parse(bannerUrl))) {
                                //                       await launchUrl(
                                //                           Uri.parse(bannerUrl));
                                //                     } else {
                                //                       print(
                                //                           'Could not launch $bannerUrl');
                                //                     }
                                //                   },
                                //                   child: Text(
                                //                     ' Check Now ',
                                //                     style: GoogleFonts.amaranth(
                                //                       fontSize: isTab(context)
                                //                           ? 12.sp
                                //                           : 14.sp,
                                //                       color: tWhite,
                                //                       fontWeight:
                                //                           FontWeight.w500,
                                //                     ),
                                //                   ),
                                //                 ),
                                //               ),
                                //           ],
                                //         ),
                                //       );
                                //     },
                                //   )
                        
                        
                          ],
                        ),
                        SizedBox(
                          height: 3.h,
                        ),
                        Image.asset(
                          Images.CHILDREN_NAME_ICON,
                          color: tPrimaryColor,
                          scale: isTab(context) ? 2 : 4.5,
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        Column(
                          children: [
                            studentDetails == null
                                ? resNok != 'NOK'
                                    ? Align(
                                        alignment: Alignment.topCenter,
                                        child: GridView.builder(
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount:
                                                2, // Number of columns
                                            childAspectRatio:
                                                0.8, // Adjust aspect ratio as needed
                                            crossAxisSpacing:
                                                10, // Space between columns
                                            mainAxisSpacing:
                                                10, // Space between rows
                                          ),
                                          itemCount:
                                              2, // Adjust item count if needed
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(), // Disable scrolling
                                          itemBuilder: (BuildContext context,
                                              int index) {
                                            return ProfilePageShimmer();
                                          },
                                        ),
                                      )
                                    : Align(
                                        alignment: Alignment.center,
                                        child: Container(
                                            height: 40.h,
                                            child: Center(
                                              child: Lottie.asset(
                                                Images.NO_DATA_LOTTIE,
                                              ),
                                            )),
                                      )
                                : SingleChildScrollView(
                                    child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 2.w),
                                      child: Column(
                                        children: [
                                          GridView.builder(
                                            shrinkWrap: true,
                                            padding: EdgeInsets.symmetric(
                                                vertical: 0),
                                            physics:
                                                NeverScrollableScrollPhysics(), // Disable scrolling
                                            gridDelegate:
                                                SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount:
                                                  2, // Number of columns
                                              childAspectRatio: isTab(context)
                                                  ? 1.0
                                                  : 0.7, // Adjust aspect ratio as needed
                                              crossAxisSpacing: isTab(context)
                                                  ? 10
                                                  : 10, // Space between columns
                                              mainAxisSpacing: isTab(context)
                                                  ? 20
                                                  : 10, // Space between rows
                                            ),
                                            itemCount: studentDetails.length,
                                            itemBuilder: (BuildContext context,
                                                int index) {
                                              var studntDetails =
                                                  studentDetails[index];
                                              return Container(
                                                decoration: BoxDecoration(
                                                    color: tWhite,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20)),
                                                // shape: RoundedRectangleBorder(
                                                //     borderRadius:
                                                //         BorderRadius.circular(
                                                //            10)),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    Center(
                                                      child: studntDetails[
                                                                      'profile_photo'] !=
                                                                  null &&
                                                              studntDetails[
                                                                      'profile_photo']
                                                                  .isNotEmpty
                                                          ? ProfileImage(
                                                              imgUrl: studntDetails[
                                                                      'profile_photo']
                                                                  .toString(),
                                                              height:
                                                                  isTab(context)
                                                                      ? 6.h
                                                                      : 10.h,
                                                              borderColor:
                                                                  tlightGray,
                                                            )
                                                          : Container(
                                                              width: 85.0,
                                                              height: 85.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            30),
                                                                image:
                                                                    DecorationImage(
                                                                  image:
                                                                      AssetImage(
                                                                    Images
                                                                        .PROFILE,
                                                                  ),
                                                                  fit: BoxFit
                                                                      .contain,
                                                                ),
                                                              ),
                                                              child: Center(
                                                                child: Icon(
                                                                  Icons.person,
                                                                  size: isTab(
                                                                          context)
                                                                      ? 40
                                                                      : 30, // Adjust icon size based on screen size
                                                                  color: Colors
                                                                      .transparent, // Icon color
                                                                ),
                                                              ),
                                                            ),
                                                    ),

                                                    Column(
                                                      children: [
                                                        TextWidget(
                                                          text: studntDetails[
                                                              'student_name'],
                                                          color: tBlack,
                                                          fontSize:
                                                              isTab(context)
                                                                  ? 9.sp
                                                                  : 11.sp,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            TextWidget(
                                                              text: 'class'.tr +
                                                                  " : ",
                                                              color: tGray,
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 8.sp
                                                                      : 8.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                            TextWidget(
                                                              text: studntDetails[
                                                                          'student_class'] ==
                                                                      null
                                                                  ? ""
                                                                  : studntDetails[
                                                                          'student_class']
                                                                      ['title'],
                                                              color: tBlack,
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 8.sp
                                                                      : 10.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            )
                                                          ],
                                                        ),
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            TextWidget(
                                                              text:
                                                                  'section'.tr +
                                                                      " : ",
                                                              color: tGray,
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 8.sp
                                                                      : 10.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                            studntDetails['student_section'] !=
                                                                        null &&
                                                                    studntDetails[
                                                                            'student_section'] !=
                                                                        ''
                                                                ? TextWidget(
                                                                    text: studntDetails[
                                                                            'student_section']
                                                                        [
                                                                        'section_name'],
                                                                    color:
                                                                        tBlack,
                                                                    fontSize: isTab(
                                                                            context)
                                                                        ? 8.sp
                                                                        : 10.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  )
                                                                : TextWidget(
                                                                    text:
                                                                        'section',
                                                                    color:
                                                                        tBlack,
                                                                    fontSize: isTab(
                                                                            context)
                                                                        ? 8.sp
                                                                        : 10.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  )
                                                          ],
                                                        ),
                                                      ],
                                                    ),

                                                    Center(
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          parentProvider.showHostel(
                                                              studntDetails[
                                                                  'is_hostel']);
                                                          print(parentProvider
                                                              .isHostel);
                                                          Navigator.push( 
                                                            context,
                                                            MaterialPageRoute(
                                                              builder: (context) =>
                                                                  BottomNavigationParent(
                                                                tabIndexId:
                                                                    0, // Ensure this is an int
                                                                studntDetails:
                                                                    studntDetails, // Ensure this has correct data type
                                                              ),
                                                            ),
                                                          );

                                                          // Estu.navigateTo(
                                                          //     context,  BottomNavigationParent(tabIndexId: 1,)
                                                          //     // HomeView(
                                                          //     //   studntDetails:
                                                          //     //       studntDetails,
                                                          //     // )

                                                          //     );
                                                        },
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      20,
                                                                  vertical: 08),
                                                          decoration: BoxDecoration(
                                                              color:
                                                                  tPrimaryColor,
                                                              border: Border.all(
                                                                  color:
                                                                      tPrimaryColor),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10)),
                                                          child: TextWidget(
                                                              text:
                                                                  'open_profile'
                                                                      .tr,
                                                              color: tWhite,
                                                              fontSize:
                                                                  isTab(context)
                                                                      ? 10.sp
                                                                      : 11.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700),
                                                        ),
                                                      ),
                                                    ),
                                                    // index == 1
                                                    //     ? SizedBox(
                                                    //         height: isTab(context) ? 1.5.h : 1.5.h,
                                                    //       )
                                                    //     : SizedBox(
                                                    //         height: isTab(context) ? 3.5.h : 3.5.h,
                                                    //       ),
                                                  ],
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                          ],
                        ),
                        SizedBox(
                          height: 6.h,
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 5.w),
                              child: Image.asset(
                                Images.HOME_LOGO_IMAGE,
                                scale: 4,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        Image.asset(
                          Images.BOTTOM_TEXT_HOME,
                          scale: isTab(context) ? 2.2 : 4,
                        ),
                        SizedBox(
                          height: 2.h,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

logoutBottomsheet(context) {
  return showModalBottomSheet(
      constraints: const BoxConstraints(
        maxWidth: double.infinity,
      ),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(15.0))),
      backgroundColor: tWhite,
      clipBehavior: Clip.none,
      context: context,
      isScrollControlled: true,
      builder: (context) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [Logout()],
          ));
}
