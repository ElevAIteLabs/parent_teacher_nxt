import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/bottomNavigation.dart/bottomNavigation.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/components/noticeborad_screen.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/components/specialDays.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/components/teacherNotifications.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/notification_teacher/notification_page.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/student_list.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/languages/languages.dart';

import 'package:flutter/material.dart';
// import 'package:flutter_html/flutter_html.dart';
import 'package:html/parser.dart' show parse;
import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import '../../api_services/teacherApiServices/HomeScreenApis.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../globalWidgets/teacherGlobalWidgets/snackBar.dart';
import '../../providers/teacherProviders/classProvider.dart';

import 'components/dashBoard.dart';
import 'components/mark_attendance.dart';
// import 'components/noticeBoard.dart';
// import 'notification_teacher/components/noticeborad_screen.dart';
import 'components/startClass.dart';
import 'package:NXT_School_managment_teacher_parent/models/teacherModels/teacherNotificationsModel.dart'
    as NOTIFICATION;
import 'drawer.dart';
import 'notification_teacher/components/noticeBoard.dart';
import 'search_student.dart';
// void main() {
//   runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomePageView()));
// }

class HomePageView extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView>
    with SingleTickerProviderStateMixin {
  final ValueNotifier<double> headerNegativeOffset = ValueNotifier<double>(0);
  final ValueNotifier<bool> appbarShadow = ValueNotifier<bool>(false);

  final double maxHeaderHeight = 140.0;
  final double minHeaderHeight = 56.0;
  final double bodyContentRatioMin = .96;
  final double bodyContentRatioMax = 1.0;

  ///must be between min and max values of body content ratio.
  final double bodyContentRatioParallax = .1;

  int page = 0;
  late List<NOTIFICATION.Detail> notifyList = [];
  int _unreadNoticeCount = 0;

  @override
  void initState() {
    fetchProviderValues();
    getNoticePeroidData();
    fetchNotifications();
    _fetchUnreadCount();
    super.initState();
  }

  @override
  void dispose() {
    headerNegativeOffset.dispose();
    appbarShadow.dispose();
    super.dispose();
  }

  void fetchNotifications() {
    UserAPI().getTeacherNotifications(context, page.toString()).then((val) {
      if (val.details != null) {
        setState(() {
          notifyList.addAll(val.details);
        });
      } else {
        print('End of data');
      }
    }).catchError((error) {
      print('Error fetching notifications: $error');
    });
  }

  Future<void> _fetchUnreadCount() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastSeenStr = prefs.getString('teacher_notices_last_seen') ?? '';
      if (lastSeenStr.isEmpty) {
        await prefs.setString(
            'teacher_notices_last_seen', DateTime.now().toIso8601String());
        if (mounted) setState(() => _unreadNoticeCount = 0);
        return;
      }
      final DateTime lastSeen = DateTime.parse(lastSeenStr);
      final res = await UserAPI().getAllNotices(context);
      if (res != null && res['status'] == 'OK' && res['details'] != null) {
        final List all = res['details'];
        int count = 0;
        for (var n in all) {
          final raw = (n['created_on'] ?? '').replaceFirst(' ', 'T');
          final createdOn = DateTime.tryParse(raw);
          if (createdOn != null && createdOn.isAfter(lastSeen)) count++;
        }
        if (mounted) setState(() => _unreadNoticeCount = count);
      }
    } catch (e) {
      print('Error fetching notice count: $e');
    }
  }

  Future<void> _markNoticesAsSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'teacher_notices_last_seen', DateTime.now().toIso8601String());
    if (mounted) setState(() => _unreadNoticeCount = 0);
  }
  // NotificationHandler _notificationHandler = NotificationHandler();

  fetchProviderValues() async {
    print('im here exicuted');
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    if (sharedPreferences.getBool('enableLocationValue') == true) {
      print('im here stored');
      EnableLocationSheet(context);
    } else {
      print('im here failed');
    }
  }

  List noticeBoardData = [];
  bool isGettingData = false;
  getNoticePeroidData() async {
    setState(() {
      isGettingData = true;
    });
    var res = await HomeScreenAPI().getNoticeBoardData(context);
    if (res['status'] == 'OK') {
      print('OOOOOKKKKKK');
      setState(() {
        isGettingData = false;
      });
      noticeBoardData = res['details'];
      print('notice board res $res');
      print('noticeBoardData>>>>>>>>>>>>>>>>>>>>>>>>>>>>>$noticeBoardData');
      print(">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>");
    } else {
      print('NOOOKKKKKK');
      setState(() {
        isGettingData = false;
      });
    }
  }

  String parseHtmlString(String htmlString) {
    final document = parse(htmlString);
    return document.body?.text ?? '';
  }

  final _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    final classProvider = Provider.of<ClassDetailsProvider>(context);
    return RefreshIndicator(
      backgroundColor: tWhite,
      onRefresh: () {
        return Estu.forceNavigateTo(context, BottomNavigation());
        // return Estu.forceNavigateTo(context, HomePageView());
      },
      child: Stack(
        children: [
          // Container(
          //   decoration: BoxDecoration(
          //     color: tWhite,
          //     image: DecorationImage(
          //       image: AssetImage(
          //           'assets/images/splashScreen.png'), // Replace with your background image path
          //       fit: BoxFit.cover, // You can adjust the fit as needed
          //     ),
          //   ),
          // ),
          Scaffold(
            backgroundColor: tWhite,
            key: _scaffoldKey,
            // drawer: Darwer(),
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(55.0),
              child: AppBar(
                scrolledUnderElevation: 0.0,
                elevation: 0,
                backgroundColor: tPrimaryColor.withOpacity(0.1),
                // leading: GestureDetector(
                //   onTap: () {
                //     MaterialLocalizations.of(context).openAppDrawerTooltip;
                //     _scaffoldKey.currentState!.openDrawer();
                //   },
                //   child: Image.asset(
                //     Images.MOREVERICON,
                //     scale: 3.5,
                //   ),
                // ),
                leadingWidth: 0,
                title: Image.asset(
                  Images.Logo,
                  height: isTab(context) ? 5.h : 8.h,
                  width: isTab(context) ? 10.w : 20.w,
                ),
                centerTitle: false,
                automaticallyImplyLeading: false,
                actions: [
                  Padding(
                    padding: EdgeInsets.only(left: 20, right: 20),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Estu.navigateTo(context, ChooseAppLanguageView());
                          },
                          child: Image.asset(
                            Images.TRANSLATE_ICON,
                            scale: isTab(context) ? 3 : 4,
                          ),
                        ),
                        SizedBox(width: 12),
                        InkWell(
                          onTap: () {
                            if (classProvider.isClassTeacher) {
                              Estu.navigateTo(context, StudentSearch());
                            } else {
                              GlobalSnackBar.showSnackBar(
                                  context, "You're not a class teacher");
                            }
                          },
                          child: Image.asset(
                            Images.SEARCH_ICON,
                            scale: isTab(context) ? 3 : 4,
                          ),
                        ),
                        SizedBox(width: 12),
                        GestureDetector(
                          onTap: () async {
                            await _markNoticesAsSeen();
                            Estu.navigateTo(
                              context,
                              Notifications(isFromeBottomNavigationteacher: 'no'),
                            );
                          },
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Image.asset(
                                'assets/icons/notification_icon.png.png',
                                scale: isTab(context) ? 3 : 4,
                              ),
                              if (_unreadNoticeCount > 0)
                                Positioned(
                                  right: -4,
                                  top: -4,
                                  child: Container(
                                    padding: EdgeInsets.all(2),
                                    constraints: BoxConstraints(minWidth: 14, minHeight: 14),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.white, width: 1.5),
                                    ),
                                    child: Center(
                                      child: Text(
                                        _unreadNoticeCount > 9 ? '9+' : '$_unreadNoticeCount',
                                        style: TextStyle(color: Colors.white, fontSize: 7, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            body: WillPopScope(
              onWillPop: () {
                return Estu.willpopAlert(context);
              },
              child: Stack(children: [
                Container(
                    // height: 15.h,
                    child: ValueListenableBuilder<double>(
                        valueListenable: headerNegativeOffset,
                        builder: (context, offset, child) {
                          return Transform.translate(
                            transformHitTests: true,
                            filterQuality: FilterQuality.high,
                            offset: Offset(0, offset * -2),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(12),
                                    bottomRight: Radius.circular(12)),
                                color: Colors.transparent,
                              ),
                            ),
                          );
                        })),
                NotificationListener<DraggableScrollableNotification>(
                  onNotification: (notification) {
                    if (notification.extent == bodyContentRatioMin) {
                      appbarShadow.value = false;
                      headerNegativeOffset.value = 0;
                    } else if (notification.extent == bodyContentRatioMax) {
                      appbarShadow.value = true;
                      headerNegativeOffset.value =
                          maxHeaderHeight - minHeaderHeight;
                    } else {
                      double newValue = (maxHeaderHeight - minHeaderHeight) -
                          ((maxHeaderHeight - minHeaderHeight) *
                              ((bodyContentRatioParallax -
                                      (notification.extent)) /
                                  (bodyContentRatioMax -
                                      bodyContentRatioParallax)));
                      appbarShadow.value = false;
                      if (newValue >= maxHeaderHeight - minHeaderHeight) {
                        appbarShadow.value = true;
                        newValue = maxHeaderHeight - minHeaderHeight;
                      } else if (newValue < 0) {
                        appbarShadow.value = false;
                        newValue = 0;
                      }
                      headerNegativeOffset.value = newValue;
                    }

                    return true;
                  },
                  child: Stack(
                    children: <Widget>[
                      DraggableScrollableSheet(
                        // expand: true,
                        initialChildSize: bodyContentRatioMin,
                        minChildSize: bodyContentRatioMin,
                        maxChildSize: bodyContentRatioMax,
                        builder: (BuildContext context,
                            ScrollController scrollController) {
                          return ListView(
                            controller: scrollController,
                            children: [
                              Stack(
                                children: <Widget>[
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: isTab(context) ? 3.w : 5.w,
                                        vertical: isTab(context) ? 0.h : 0.h),
                                    child: Column(
                                      children: [
                                        StartClass(),
                                        SizedBox(
                                            height: isTab(context) ? 2.h : 2.h),
                                        MarkAttendContainer(),
                                        SizedBox(
                                            height: isTab(context) ? 2.h : 2.h),
                                        DashBoard(),
                                        SizedBox(
                                            height: isTab(context) ? 2.h : 3.h),
                                        Row(
                                          children: [
                                            Text(
                                              'Updates',
                                              style: GoogleFonts.amaranth(
                                                color: tBlack,
                                                fontSize: isTab(context)
                                                    ? 14.sp
                                                    : 16.sp,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                            height: isTab(context) ? 2.h : 2.h),
                                        Container(
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: tGray.withOpacity(0.2)),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Flexible(
                                                flex: 4,
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                  20)),
                                                  child: Image.asset(
                                                    'assets/images/backiconnotice.png',
                                                    // color: tPrimaryGray,
                                                    scale:
                                                        isTab(context) ? 2 : 4,
                                                  ),
                                                ),
                                              ),
                                              Flexible(
                                                flex: 28,
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 5),
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        padding:
                                                            EdgeInsets.only(
                                                                right: 55,
                                                                bottom: 8),
                                                        child: Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              "Notice Board",
                                                              style: GoogleFonts
                                                                  .amaranth(
                                                                color:
                                                                    tblackcolor,
                                                                fontSize: isTab(
                                                                        context)
                                                                    ? 14.sp
                                                                    : 16.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Column(
                                                        children: [
                                                          isGettingData == 'NOK'
                                                              ? Container(
                                                                  height: 11.h,
                                                                  child: Center(
                                                                      child: Text(
                                                                          "No notice found")),
                                                                )
                                                              : noticeBoardData ==
                                                                      null
                                                                  ? Container(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              10),
                                                                      child:
                                                                          SpinKitRotatingCircle(
                                                                        color: Colors
                                                                            .white,
                                                                        // size: loaderWidth ,
                                                                      ),
                                                                    )
                                                                  : Column(
                                                                      children: [
                                                                        Container(
                                                                          height: isTab(context)
                                                                              ? 14.h
                                                                              : 14.h,
                                                                          child:
                                                                              Center(
                                                                            child: noticeBoardData.isNotEmpty && noticeBoardData.length > 0
                                                                                ? Container(
                                                                                    child: SingleChildScrollView(
                                                                                      child: Column(
                                                                                        // crossAxisAlignment: CrossAxisAlignment.center,
                                                                                        // mainAxisAlignment: MainAxisAlignment.center,
                                                                                        children: [
                                                                                          Text(
                                                                                            parseHtmlString(noticeBoardData[0]['title'].toString()),
                                                                                            style: TextStyle(
                                                                                              fontWeight: FontWeight.w800,
                                                                                              fontSize: isTab(context) ? 10.sp : 11.sp,
                                                                                            ),
                                                                                            overflow: TextOverflow.ellipsis,
                                                                                          )

//                                                                                           Text(
//   noticeBoardData[0]['title'].toString(),
//   style: TextStyle(
//     fontWeight: FontWeight.w800,
//     fontSize: isTab(context) ? 10.sp : 11.sp,
//   ),
//   overflow: TextOverflow.ellipsis,
// )

                                                                                          // Html(
                                                                                          //   data: noticeBoardData[0]['title'].toString(),
                                                                                          //   style: {
                                                                                          //     'p': Style(
                                                                                          //       fontWeight: FontWeight.w800,
                                                                                          //       fontSize: FontSize(isTab(context) ? 10.sp : 11.sp),
                                                                                          //       textOverflow: TextOverflow.ellipsis,
                                                                                          //     ),
                                                                                          //   },
                                                                                          // ),
                                                                                          ,
                                                                                          Text(
                                                                                            parseHtmlString(noticeBoardData[0]['description'].toString()),
                                                                                            style: TextStyle(
                                                                                              fontWeight: FontWeight.w800,
                                                                                              fontSize: isTab(context) ? 10.sp : 11.sp,
                                                                                            ),
                                                                                            overflow: TextOverflow.ellipsis,
                                                                                          )

                                                                                          // Html(
                                                                                          //   data: noticeBoardData[0]['description'].toString(),
                                                                                          //   style: {
                                                                                          //     'p': Style(
                                                                                          //       fontWeight: FontWeight.w600,
                                                                                          //       fontSize: FontSize(isTab(context) ? 8.sp : 10.sp),
                                                                                          //       textOverflow: TextOverflow.ellipsis,
                                                                                          //     ),
                                                                                          //   },
                                                                                          // ),
                                                                                          // Html(
                                                                                          //   // data: noticeBoardData[0]['title'].toString(),
                                                                                          // //  details['title'].toString(),
                                                                                          //   data: noticeBoardData[0]['description'].toString(),
                                                                                          //   style: {
                                                                                          //     'p': Style(
                                                                                          //       // maxLines: 0,
                                                                                          //       textOverflow: TextOverflow. ellipsis,
                                                                                          //     ),
                                                                                          //   },
                                                                                          // ),
                                                                                        ],
                                                                                      ),
                                                                                    ),
                                                                                  )
                                                                                : Center(child: Text('No notice available')),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                          // SizedBox(
                                                          //   height: 0.5.h,
                                                          // ),
                                                          // Padding(
                                                          //   padding: const EdgeInsets.all(8.0),
                                                          //   child: Center(child: NoticeBoard()),
                                                          // )
                                                        ],
                                                      ),
                                                      noticeBoardData
                                                                  .isNotEmpty &&
                                                              noticeBoardData
                                                                      .length >
                                                                  0
                                                          ? Padding(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal: isTab(
                                                                              context)
                                                                          ? 5.w
                                                                          : 10),
                                                              child:
                                                                  GestureDetector(
                                                                onTap: () {
                                                                  Estu.navigateTo(
                                                                      context,
                                                                      NoticeBorad());
                                                                },
                                                                child:
                                                                    Container(
                                                                  margin: EdgeInsets
                                                                      .symmetric(
                                                                          vertical:
                                                                              5),
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .end,
                                                                    children: [
                                                                      Text(
                                                                        "View all",
                                                                        style: GoogleFonts
                                                                            .wixMadeforDisplay(
                                                                          color:
                                                                              tBlack,
                                                                          fontSize: isTab(context)
                                                                              ? 10.sp
                                                                              : 12.sp,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                        ),
                                                                      ),
                                                                      SizedBox(
                                                                        width:
                                                                            2.w,
                                                                      ),
                                                                      Image.asset(
                                                                          Images
                                                                              .HOME_LEFT_HORIZONAT_ARROW,
                                                                          scale: isTab(context)
                                                                              ? 2
                                                                              : 3.5)
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          : SizedBox(
                                                              height: 2.h,
                                                            )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 0.5.h,
                                        ),
                                        SizedBox(
                                          height: 1.h,
                                        ),
                                        Row(
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 2.w),
                                              child: Image.asset(
                                                Images.HOME_LOGONEW_TRAN,
                                                scale: isTab(context) ? 3 : 5,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        Image.asset(
                                          Images.BOTTOM_TEXT_HOME,
                                          scale: isTab(context) ? 2.5 : 4,
                                        ),
                                        SizedBox(
                                          height: 3.h,
                                        )
                                        // NoticeBoard(),
                                        // SizedBox(
                                        //     height: isTab(context) ? 2.h : 2.h),
                                        // Todaybirtday(isInClass: false),
                                        // SizedBox(
                                        //     height: isTab(context) ? 2.h : 2.h),
                                        // SpecialDays(),
                                        // SizedBox(
                                        //     height: isTab(context) ? 5.h : 5.h),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                )
              ]),
            ),
            // drawer: Drawer(),
          ),
        ],
      ),
    );
  }
}

void EnableLocationSheet(BuildContext context) {
  showModalBottomSheet(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(18.0),
      ),
    ),
    backgroundColor: tWhite,
    isDismissible: false,
    context: context,
    isScrollControlled: true,
    builder: (context) => Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: isTab(context) ? 5.h : 5.h,
          ),
          Text(
            "please_enable_location".tr,
            style: TextStyle(
              fontSize: isTab(context) ? 18.sp : 20.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: isTab(context) ? 2.h : 2.h,
          ),
          Text(
            "verify_your_location_to_mark_your_attendance".tr,
            style: TextStyle(
              fontSize: isTab(context) ? 10.sp : 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          // Text(
          //   "attendance",
          //   style: TextStyle(
          //     fontSize: isTab(context) ? 10.sp : 12.sp,
          //     fontWeight: FontWeight.w500,
          //   ),
          // ),
          SizedBox(
            height: isTab(context) ? 5.h : 5.h,
          ),
          Button(
            bottonText: "enable_location".tr,
            borderSide: BorderSide(
              color: tPrimaryColor,
            ),
            onTap: (startLoading, stopLoading, btnState) async {
              SharedPreferences sharedPreferences =
                  await SharedPreferences.getInstance();

              sharedPreferences.setBool('enableLocationValue', false);
              Estu.navigateBack(context);
            },
            color: tPrimaryColor,
            textcolor: tWhite,
            height: isTab(context) ? 6.5.h : 6.5.h,
            width: 50.w,
          ),
          SizedBox(
            height: isTab(context) ? 3.h : 3.h,
          ),
        ],
      ),
    ),
  );
}
