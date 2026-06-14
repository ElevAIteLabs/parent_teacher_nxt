import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/assessments/assessments.dart';
import 'package:NXT_School_managment_teacher_parent/views/homePage/components/dashBoard.dart';
import 'package:NXT_School_managment_teacher_parent/views/homePage/components/noticeBoard.dart';
import 'package:NXT_School_managment_teacher_parent/views/homePage/components/studentInfo.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/languages/languages.dart';
import 'package:NXT_School_managment_teacher_parent/views/notification/notification.dart';
// import 'package:NXT_School_managment_teacher_parent/views/notification/notification.dart';
import 'package:NXT_School_managment_teacher_parent/views/choose_student_card/choose_studentcard.dart';
import 'package:NXT_School_managment_teacher_parent/views/search/parent_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_shimmer/flutter_shimmer.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import '../assessments/assessments.dart';p
import '../bottomNavigationParent.dart';
import '../dairy/dairyPage.dart';
// import '../dairy/dairyPage.dart';

class HomeView extends StatefulWidget {
  HomeView({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<StatefulWidget> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final ValueNotifier<double> headerNegativeOffset = ValueNotifier<double>(0);
  final ValueNotifier<bool> appbarShadow = ValueNotifier<bool>(false);

  final double maxHeaderHeight = 100.0;
  final double minHeaderHeight = 56.0;
  final double bodyContentRatioMin = .99;
  final double bodyContentRatioMax = 1.0;
  int page = 0;
  int _unreadNotificationCount = 0;

  ///must be between min and max values of body content ratio.
  final double bodyContentRatioParallax = .9;
  bool _isLoading = true;
  @override
  void initState() {
    // fetchStudentDetails();
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadData();
    print('jhsggs<<<<<<<<<<<<<<<<<');
    print(widget.studntDetails);
    print('ishostelassigned');
    print(widget.studntDetails['is_hostel']);
    print(widget.studntDetails['key_skill_tyro']);
    log(widget.studntDetails.toString());
    print("tttttttttttttttttttttttttttttttt");
    fetchUpcomingDairy();

    //    print("ssssssssssssssssssssssssssssss");
    fetchAssessmentList();
    //  print("ssssssssssssssssssssssssssssss");
    fetchNoticeBoardDetails();
    fetchNotifications();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      fetchUpcomingDairy();
    }
  }

  void _loadData() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(Duration(milliseconds: 400));
    setState(() {
      _isLoading = false;
    });
  }

  var noticeBoardDetails = []; // Initialize as an empty list

  Future<void> fetchNoticeBoardDetails() async {
    try {
      var response = await UserAPI().getNoticeBoardDetails(
          context, widget.studntDetails['student_id'].toString());

      if (response != null && response['status'] == 'OK') {
        setState(() {
          noticeBoardDetails =
              response['details']; // Assign the list of details
          print(noticeBoardDetails);
        });
      } else {
        setState(() {
          noticeBoardDetails = []; // Handle case where the API call fails
        });
      }
    } catch (e) {
      setState(() {
        noticeBoardDetails = []; // Handle error by clearing the list
      });
      print('Error fetching notice board details: $e');
    }
  }

  var assessmentList = [];
  var resNok;

  Future<void> fetchAssessmentList() async {
    var response = await UserAPI().getUpcomingAssessmentList(
        context, widget.studntDetails['student_id'].toString());
    if (response != null && response['status'] == 'OK') {
      setState(() {
        print(
            "kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk");
        assessmentList = response['details'];
      });
    } else {
      resNok = response['status'];
      setState(() {});
    }
  }

  var upcomingDairy = [];
  var dairyResNok;

  Future<void> fetchUpcomingDairy() async {
    var response = await UserAPI().getUpcomingDairy(
        context, widget.studntDetails['student_id'].toString());
    if (response != null && response['status'] == 'OK') {
      setState(() {
        upcomingDairy = response['details'];
        dairyResNok = null;
      });
    } else {
      setState(() {
        dairyResNok = 'NOK';
      });
    }
  }

  var specialDays = [];

  fetchSpecialDays() async {
    var response = await UserAPI()
        .getSpecialdays(context, widget.studntDetails['student_id'].toString());
    if (response != null && response['status'] == 'OK') {
      setState(() {
        specialDays = response['details'];
      });
      // print(specializationTitle);
      // print(specializationId);
    } else {
      resNok = response['status'];
      setState(() {});
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    headerNegativeOffset.dispose();
    appbarShadow.dispose();

    super.dispose();
  }

  var response;
  var studentDetails;

  final _scaffoldKey = GlobalKey<ScaffoldState>();
  void fetchNotifications() async {
    if (widget.studntDetails == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastSeenStr = prefs.getString('parent_notices_last_seen') ?? '';

      // First time ever — mark now as seen so old notices don't all appear unread
      if (lastSeenStr.isEmpty) {
        await prefs.setString(
            'parent_notices_last_seen', DateTime.now().toIso8601String());
        if (mounted) setState(() => _unreadNotificationCount = 0);
        return;
      }

      final DateTime lastSeen = DateTime.parse(lastSeenStr);

      final res = await UserAPI().getAllNotices(
          context, widget.studntDetails['student_id'].toString());
      if (res != null && res['status'] == 'OK' && res['details'] != null) {
        final List all = res['details'];
        int unread = 0;
        for (var n in all) {
          final raw = (n['created_on'] ?? '').replaceFirst(' ', 'T');
          final createdOn = DateTime.tryParse(raw);
          if (createdOn != null && createdOn.isAfter(lastSeen)) {
            unread++;
          }
        }
        if (mounted) setState(() => _unreadNotificationCount = unread);
      }
    } catch (error) {
      print('Error fetching notifications: $error');
    }
  }

  Future<void> _markNotificationsAsSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'parent_notices_last_seen', DateTime.now().toIso8601String());
    if (mounted) setState(() => _unreadNotificationCount = 0);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      backgroundColor: tWhite,
      onRefresh: () {
        return Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BottomNavigationParent(
              tabIndexId: 0, // Ensure this is an int
              studntDetails:
                  widget.studntDetails, // Ensure this has correct data type
            ),
          ),
        );
      },
      child: WillPopScope(
        onWillPop: () {
          return Estu.forceNavigateTo(context, StudentCard());
        },
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: tWhite,
                image: DecorationImage(
                  image: AssetImage(
                      'assets/images/splashScreen.png'), // Replace with your background image path
                  fit: BoxFit.cover, // You can adjust the fit as needed
                ),
              ),
            ),
            Scaffold(
              key: _scaffoldKey,
              backgroundColor: Colors.transparent,

              // drawer: HomeDrawer(studntDetails: widget.studntDetails),
              appBar: PreferredSize(
                preferredSize: Size.fromHeight(55.0),
                child: AppBar(
                  scrolledUnderElevation: 0.0,
                  elevation: 0,
                  backgroundColor: tPrimaryColor.withOpacity(0.1),
                  leadingWidth: 0,
                  automaticallyImplyLeading: false,
                  title: Image.asset(
                    Images.Logo,
                    height: isTab(context) ? 5.h : 8.h,
                    width: isTab(context) ? 10.w : 20.w,
                  ),
                  centerTitle: false,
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
                          GestureDetector(
                            onTap: () {
                              Estu.navigateTo(
                                context,
                                ParentSearch(studntDetails: widget.studntDetails),
                              );
                            },
                            child: Image.asset(
                              Images.SEARCH_ICON,
                              scale: isTab(context) ? 3 : 4,
                            ),
                          ),
                          SizedBox(width: 12),
                          GestureDetector(
                            onTap: () async {
                              await _markNotificationsAsSeen();
                              Estu.navigateTo(
                                context,
                                Notifications(
                                  studntDetails: widget.studntDetails,
                                  isFromeBottomNavigation: 'no',
                                ),
                              );
                            },
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Image.asset(
                                  Images.NOTFICATION_ICON,
                                  scale: isTab(context) ? 3 : 4,
                                ),
                                if (_unreadNotificationCount > 0)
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
                                          _unreadNotificationCount > 9 ? '9+' : '$_unreadNotificationCount',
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
              //  PreferredSize(
              //   preferredSize: Size.fromHeight(60.0),
              //   child: AppBar(
              //     scrolledUnderElevation: 0.0,
              //     elevation: 0,
              //     backgroundColor: Color.fromRGBO(38, 97, 27, 0.06),
              //     // leading: Image.asset(
              //     //   Images.Logo,
              //     // ),
              //     leadingWidth: 0,
              //     title: Image.asset(
              //       Images.Logo,
              //       height: 20.h,
              //       width: isTab(context) ? 20.w : 30.w,
              //     ),
              //     centerTitle: false,

              //     // GestureDetector(
              //     //   onTap: () {
              //     //     MaterialLocalizations.of(context).openAppDrawerTooltip;
              //     //     _scaffoldKey.currentState!.openDrawer();
              //     //   },
              //     //   child: Padding(
              //     //     padding: EdgeInsets.symmetric(
              //     //         horizontal: isTab(context) ? 0.6.h : 1.3.h,
              //     //         vertical: isTab(context) ? 0.6.h : 0.8.h),
              //     //     child: Container(
              //     //       padding: EdgeInsets.all(7),
              //     //       decoration: BoxDecoration(
              //     //           color: tBlack.withOpacity(0.30),
              //     //           borderRadius: BorderRadius.circular(8)),
              //     //       child: Image.asset(
              //     //         Images.DRAWER_ICON,
              //     //         scale: isTab(context) ? 2 : 3.5,
              //     //       ),
              //     //     ),
              //     //   ),
              //     // ),
              //     automaticallyImplyLeading: false,
              //     actions: [
              //       Padding(
              //         padding: const EdgeInsets.all(8.0),
              //         child: Row(
              //           children: [
              //             // Text(widget.studntDetails['student_name']),
              //             // GestureDetector(
              //             //   onTap: () {
              //             //     MaterialLocalizations.of(context).openAppDrawerTooltip;
              //             //     _scaffoldKey.currentState!.openDrawer();
              //             //   },
              //             //   child: Container(
              //             //     margin: EdgeInsets.symmetric(
              //             //         horizontal: isTab(context) ? 0.5.h : 1.3.h,
              //             //         vertical: isTab(context) ? 0.5.h : 1.h),
              //             //     padding: EdgeInsets.all(5),
              //             //     decoration: BoxDecoration(
              //             //         color: tBlack.withOpacity(0.30),
              //             //         borderRadius: BorderRadius.circular(8)),
              //             //     child: Icon(
              //             //       Icons.menu_outlined,
              //             //       size: 25,
              //             //       color: tWhite,
              //             //     ),
              //             //   ),
              //             // ),
              //             GestureDetector(
              //                 onTap: () {
              //                   Estu.navigateTo(
              //                       context, ChooseAppLanguageView());
              //                 },
              //                 child: Image.asset(
              //                   Images.TRANSLATE_ICON,
              //                   scale: 5,
              //                 )),
              //             SizedBox(
              //               width: 2.w,
              //             ),
              //             GestureDetector(
              //                 onTap: () {
              //                   print('hereee notifcation>>>>');
              //                   Estu.navigateTo(context, Notifications());
              //                 },
              //                 child: Image.asset(
              //                   Images.NOTFICATION_ICON,
              //                   scale: 5,
              //                 )),
              //           ],
              //         ),
              //       ),
              //     ],
              //   ),
              // ),

              body: Stack(children: [
                Container(
                  height: 6.h,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(12),
                          bottomRight: Radius.circular(12)),
                      color: Color.fromRGBO(38, 97, 27, 0.06),
                    ),
                  ),
                ),
                // Container(
                //     height: 10.h,
                //     child: ValueListenableBuilder<double>(
                //         valueListenable: headerNegativeOffset,
                //         builder: (context, offset, child) {
                //           return Transform.translate(
                //             offset: Offset(0, offset * -90),
                //             child: Container(
                //               decoration: BoxDecoration(
                //                 borderRadius: BorderRadius.only(
                //                     bottomLeft: Radius.circular(12),
                //                     bottomRight: Radius.circular(12)),
                //                 color: Color.fromRGBO(38, 97, 27, 0.06),
                //               ),
                //             ),
                //           );
                //         })),
                NotificationListener<DraggableScrollableNotification>(
                  // onNotification: (notification) {
                  //   if (notification.extent == bodyContentRatioMin) {
                  //     appbarShadow.value = false;
                  //     headerNegativeOffset.value = 0;
                  //   } else if (notification.extent == bodyContentRatioMax) {
                  //     appbarShadow.value = true;
                  //     headerNegativeOffset.value =
                  //         maxHeaderHeight - minHeaderHeight;
                  //   } else {
                  //     double newValue = (maxHeaderHeight - minHeaderHeight) -
                  //         ((maxHeaderHeight - minHeaderHeight) *
                  //             ((bodyContentRatioParallax -
                  //                     (notification.extent)) /
                  //                 (bodyContentRatioMax -
                  //                     bodyContentRatioParallax)));
                  //     appbarShadow.value = false;
                  //     if (newValue >= maxHeaderHeight - minHeaderHeight) {
                  //       appbarShadow.value = true;
                  //       newValue = maxHeaderHeight - minHeaderHeight;
                  //     } else if (newValue < 0) {
                  //       appbarShadow.value = false;
                  //       newValue = 0;
                  //     }
                  //     headerNegativeOffset.value = newValue;
                  //   }

                  //   return true;
                  // },
                  child: Stack(
                    children: <Widget>[
                      DraggableScrollableSheet(
                        initialChildSize: bodyContentRatioMin,
                        minChildSize: bodyContentRatioMin,
                        // maxChildSize: bodyContentRatioMax,
                        builder: (BuildContext context,
                            ScrollController scrollController) {
                          return ListView(
                              controller: scrollController,
                              children: [
                                Stack(
                                  children: <Widget>[
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4.w),
                                      child: Column(
                                        children: [
                                          _isLoading
                                              ? Stack(
                                                  children: [
                                                    Shimmer.fromColors(
                                                      baseColor:
                                                          Colors.grey[300]!,
                                                      highlightColor:
                                                          Colors.grey[100]!,
                                                      child: Container(
                                                        height: 15.h,
                                                        decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10)),
                                                      ),
                                                    ),
                                                    ProfileShimmer()
                                                  ],
                                                )
                                              : StudentInfo(
                                                  studntDetails:
                                                      widget.studntDetails),
                                          SizedBox(
                                              height:
                                                  isTab(context) ? 2.h : 2.h),
                                          _isLoading
                                              ? Stack(
                                                  children: [
                                                    GridView.builder(
                                                      shrinkWrap: true,
                                                      physics:
                                                          NeverScrollableScrollPhysics(),
                                                      gridDelegate:
                                                          SliverGridDelegateWithFixedCrossAxisCount(
                                                        childAspectRatio:
                                                            isTab(context)
                                                                ? 1.0
                                                                : 0.9,
                                                        crossAxisCount: 3,
                                                        mainAxisSpacing: 10,
                                                        crossAxisSpacing: 10,
                                                      ),
                                                      itemCount: 12,
                                                      itemBuilder:
                                                          (BuildContext context,
                                                              int index) {
                                                        return Shimmer
                                                            .fromColors(
                                                          baseColor:
                                                              Colors.grey[300]!,
                                                          highlightColor:
                                                              Colors.grey[100]!,
                                                          child: Container(
                                                            // height: 12.h,
                                                            // width: 50.w,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: tWhite,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12.0),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                    // ProfilePageShimmer()
                                                  ],
                                                )
                                              : DashBoard(
                                                  studntDetails:
                                                      widget.studntDetails),
                                          SizedBox(
                                              height:
                                                  isTab(context) ? 2.h : 2.h),

                                          // GestureDetector(
                                          //   onTap: () {
                                          //     Estu.navigateTo(
                                          //         context,
                                          //         NoticeBoardPage(
                                          //           studntDetails:
                                          //               widget.studntDetails,
                                          //         ));
                                          //   },
                                          //   child: Container(
                                          //     child: Text("NOTICE BOARDS"),
                                          //   ),
                                          // ),
                                          // NoticeBoard(
                                          //     studntDetails:
                                          //         widget.studntDetails),
                                          SizedBox(
                                              height:
                                                  isTab(context) ? 2.h : 1.h),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 10),
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              // color: tPrimaryColor.withOpacity(0.4)
                                            ),
                                            child: Text(
                                              'Updates',
                                              style: GoogleFonts.amaranth(
                                                color: tBlack,
                                                fontSize: isTab(context)
                                                    ? 12.sp
                                                    : 14.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              height:
                                                  isTab(context) ? 3.h : 2.h),
                                          Container(
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Flexible(
                                                      flex: 6,
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20),
                                                            color: tredcolor
                                                                .withOpacity(
                                                                    0.3)),
                                                        width: double.infinity,
                                                        child: Column(
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Container(
                                                                  padding: EdgeInsets.symmetric(
                                                                      vertical:
                                                                          18,
                                                                      horizontal:
                                                                          18),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                          color:
                                                                              tredcolor,
                                                                          borderRadius:
                                                                              BorderRadius.only(
                                                                            bottomLeft:
                                                                                Radius.circular(10),
                                                                            bottomRight:
                                                                                Radius.circular(20),
                                                                            topLeft:
                                                                                Radius.circular(20),
                                                                            topRight:
                                                                                Radius.circular(10),
                                                                          )),
                                                                  child: Image
                                                                      .asset(
                                                                    Images
                                                                        .HOME_NOTICEPERIOD,
                                                                    scale: isTab(
                                                                            context)
                                                                        ? 4
                                                                        : 5.2,
                                                                  ),
                                                                ),
                                                                Container(
                                                                    margin: EdgeInsets
                                                                        .only(
                                                                            left:
                                                                                8),
                                                                    child: Text(
                                                                      "Notice Board",
                                                                      style: GoogleFonts
                                                                          .amaranth(
                                                                        color:
                                                                            tWhite,
                                                                        fontSize: isTab(context)
                                                                            ? 11.sp
                                                                            : 13.sp,
                                                                        fontWeight:
                                                                            FontWeight.w700,
                                                                      ),
                                                                    )),
                                                              ],
                                                            ),
                                                            Padding(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                horizontal: 20,
                                                              ),
                                                              child: Column(
                                                                children: [
                                                                  // ignore: unnecessary_null_comparison
                                                                  if (noticeBoardDetails ==
                                                                          null ||
                                                                      noticeBoardDetails
                                                                          .isEmpty)
                                                                    Container(
                                                                      height:
                                                                          13.0.h,
                                                                      child: Center(
                                                                          child: Text(
                                                                        "No notice found",
                                                                        style: GoogleFonts
                                                                            .wixMadeforDisplay(
                                                                          color:
                                                                              tBlack,
                                                                          fontSize: isTab(context)
                                                                              ? 8.sp
                                                                              : 10.sp,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                        ),
                                                                      )),
                                                                    )
                                                                  else
                                                                    Column(
                                                                      children: [
                                                                        Container(
                                                                          // color: tWhite,
                                                                          height:
                                                                              10.h,

                                                                          child:
                                                                              SingleChildScrollView(
                                                                            child:
                                                                                Center(
                                                                              child: noticeBoardDetails.isNotEmpty && noticeBoardDetails.length > 0
                                                                                  ? Column(
                                                                                      children: [
                                                                                        HtmlWidget(
                                                                                          noticeBoardDetails[0]['title'].toString(), // Access index 1
                                                                                          textStyle: GoogleFonts.wixMadeforDisplay(
                                                                                            color: tBlack,
                                                                                            fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                                            fontWeight: FontWeight.w600,
                                                                                          ),
                                                                                        ),
                                                                                        HtmlWidget(
                                                                                          noticeBoardDetails[0]['description'].toString(), // Access index 1
                                                                                          textStyle: GoogleFonts.wixMadeforDisplay(
                                                                                            color: tBlack,
                                                                                            fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                                            fontWeight: FontWeight.w600,
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    )
                                                                                  : Text(
                                                                                      'No notice available',
                                                                                      style: GoogleFonts.wixMadeforDisplay(
                                                                                        color: tBlack,
                                                                                        fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                                        fontWeight: FontWeight.w500,
                                                                                      ),
                                                                                    ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        if (noticeBoardDetails
                                                                            .isNotEmpty)
                                                                          GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              Estu.navigateTo(
                                                                                  context,
                                                                                  NoticeBoardPage(
                                                                                    studntDetails: widget.studntDetails,
                                                                                  ));
                                                                            },
                                                                            child:
                                                                                Container(
                                                                              margin: EdgeInsets.only(bottom: 5),
                                                                              child: Row(
                                                                                mainAxisAlignment: MainAxisAlignment.end,
                                                                                children: [
                                                                                  Text(
                                                                                    "View all",
                                                                                    style: GoogleFonts.wixMadeforDisplay(
                                                                                      color: tBlack,
                                                                                      fontSize: isTab(context) ? 9.sp : 12.sp,
                                                                                      fontWeight: FontWeight.w500,
                                                                                    ),
                                                                                  ),
                                                                                  SizedBox(
                                                                                    width: 2.w,
                                                                                  ),
                                                                                  Image.asset(Images.HOME_LEFT_HORIZONAT_ARROW, scale: isTab(context) ? 3 : 3.5)
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          )
                                                                      ],
                                                                    ),
                                                                  SizedBox(
                                                                    height:
                                                                        0.5.h,
                                                                  ),
                                                                ],
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 2.w,
                                                    ),
                                                    Flexible(
                                                      flex: 6,
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20),
                                                            color: tblue
                                                                .withOpacity(
                                                                    0.3)),
                                                        width: double.infinity,
                                                        child: Column(
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Container(
                                                                  padding: EdgeInsets.symmetric(
                                                                      vertical:
                                                                          18,
                                                                      horizontal:
                                                                          18),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                          color:
                                                                              tblue,
                                                                          borderRadius:
                                                                              BorderRadius.only(
                                                                            bottomLeft:
                                                                                Radius.circular(10),
                                                                            bottomRight:
                                                                                Radius.circular(20),
                                                                            topLeft:
                                                                                Radius.circular(20),
                                                                            topRight:
                                                                                Radius.circular(10),
                                                                          )),
                                                                  child: Image
                                                                      .asset(
                                                                    Images
                                                                        .HOME_ASSIGNMENTICON,
                                                                    scale: isTab(
                                                                            context)
                                                                        ? 4
                                                                        : 5.2,
                                                                  ),
                                                                ),
                                                                Container(
                                                                    margin: EdgeInsets
                                                                        .only(
                                                                            left:
                                                                                8),
                                                                    child: Text(
                                                                      "Assignments",
                                                                      style: GoogleFonts
                                                                          .amaranth(
                                                                        color:
                                                                            tWhite,
                                                                        fontSize: isTab(context)
                                                                            ? 11.sp
                                                                            : 13.sp,
                                                                        fontWeight:
                                                                            FontWeight.w700,
                                                                      ),
                                                                    )),
                                                              ],
                                                            ),
                                                            Padding(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                horizontal: 20,
                                                              ),
                                                              child: Column(
                                                                children: [
                                                                  resNok ==
                                                                          'NOK'
                                                                      ? Container(
                                                                          height:
                                                                              13.0.h,
                                                                          child: Center(
                                                                              child: Text(
                                                                            "No Assignments found",
                                                                            style:
                                                                                GoogleFonts.wixMadeforDisplay(
                                                                              color: tBlack,
                                                                              fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                              fontWeight: FontWeight.w500,
                                                                            ),
                                                                          )),
                                                                        )
                                                                      // ignore: unnecessary_null_comparison
                                                                      : assessmentList ==
                                                                              null
                                                                          ? Container(
                                                                              padding: EdgeInsets.all(10),
                                                                              child: SpinKitRotatingCircle(
                                                                                color: Colors.white,
                                                                                // size: loaderWidth ,
                                                                              ),
                                                                            )
                                                                          : Column(
                                                                              children: [
                                                                                Container(
                                                                                  height: 9.h,
                                                                                  child: Center(
                                                                                    child: ConstrainedBox(
                                                                                      constraints: BoxConstraints(
                                                                                        maxHeight: 10.sp * 4, // This sets the height for 4 lines of text
                                                                                      ),
                                                                                      child: assessmentList.isNotEmpty && assessmentList.length > 0
                                                                                          ? SingleChildScrollView(
                                                                                              child: Column(
                                                                                                children: [
                                                                                                  HtmlWidget(
                                                                                                    assessmentList[0]['assignment_details']['subject_name'].toString(), // Access index 1
                                                                                                    textStyle: GoogleFonts.wixMadeforDisplay(
                                                                                                      color: tBlack,
                                                                                                      fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                    ),
                                                                                                  ),
                                                                                                  HtmlWidget(
                                                                                                    assessmentList[0]['assignment_details']['assessment'].toString(), // Access index 1
                                                                                                    textStyle: GoogleFonts.wixMadeforDisplay(
                                                                                                      color: tBlack,
                                                                                                      fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                    ),
                                                                                                  ),
                                                                                                ],
                                                                                              ),
                                                                                            )
                                                                                          : Text(
                                                                                              'No Assignments available',
                                                                                              style: GoogleFonts.wixMadeforDisplay(
                                                                                                color: tBlack,
                                                                                                fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                                                fontWeight: FontWeight.w500,
                                                                                              ),
                                                                                            ), // Fallback text if data is not available
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                                GestureDetector(
                                                                                  onTap: () {
                                                                                    Estu.navigateTo(context, Assessments(studntDetails: widget.studntDetails));
                                                                                    // Estu.navigateTo(
                                                                                    //   context,
                                                                                    //   AssessmentPage(studentDetails: widget.studntDetails),
                                                                                    // );
                                                                                  },
                                                                                  child: Container(
                                                                                    margin: EdgeInsets.symmetric(vertical: 5),
                                                                                    child: Row(
                                                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                                                      children: [
                                                                                        Text(
                                                                                          "View all",
                                                                                          style: GoogleFonts.wixMadeforDisplay(
                                                                                            color: tBlack,
                                                                                            fontSize: isTab(context) ? 9.sp : 12.sp,
                                                                                            fontWeight: FontWeight.w500,
                                                                                          ),
                                                                                        ),
                                                                                        SizedBox(
                                                                                          width: 2.w,
                                                                                        ),
                                                                                        Image.asset(Images.HOME_LEFT_HORIZONAT_ARROW, scale: isTab(context) ? 3 : 3.5)
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                )
                                                                              ],
                                                                            ),
                                                                  SizedBox(
                                                                    height:
                                                                        0.5.h,
                                                                  ),
                                                                ],
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 8),
                                                Row(
                                                  children: [
                                                    Flexible(
                                                      flex: 6,
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20),
                                                            color: tYellow
                                                                .withOpacity(
                                                                    0.3)),
                                                        width: double.infinity,
                                                        child: Column(
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Container(
                                                                  padding: EdgeInsets.symmetric(
                                                                      vertical:
                                                                          18,
                                                                      horizontal:
                                                                          18),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                          color:
                                                                              tYellow,
                                                                          borderRadius:
                                                                              BorderRadius.only(
                                                                            bottomLeft:
                                                                                Radius.circular(10),
                                                                            bottomRight:
                                                                                Radius.circular(20),
                                                                            topLeft:
                                                                                Radius.circular(20),
                                                                            topRight:
                                                                                Radius.circular(10),
                                                                          )),
                                                                  child: Image
                                                                      .asset(
                                                                    Images
                                                                        .HOME_UPCOMING_DIARY,
                                                                    scale: isTab(
                                                                            context)
                                                                        ? 4
                                                                        : 5.2,
                                                                  ),
                                                                ),
                                                                Container(
                                                                    width: 25.w,
                                                                    margin: EdgeInsets
                                                                        .only(
                                                                            left:
                                                                                8),
                                                                    child: Text(
                                                                      "Diary",
                                                                      style: GoogleFonts
                                                                          .amaranth(
                                                                        color:
                                                                            tWhite,
                                                                        fontSize: isTab(context)
                                                                            ? 11.sp
                                                                            : 13.sp,
                                                                        fontWeight:
                                                                            FontWeight.w700,
                                                                      ),
                                                                    )),
                                                              ],
                                                            ),
                                                            Padding(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                horizontal: 20,
                                                              ),
                                                              child: Column(
                                                                children: [
                                                                  dairyResNok ==
                                                                          'NOK'
                                                                      ? Container(
                                                                          height:
                                                                              14.0.h,
                                                                          child: Center(
                                                                              child: Text(
                                                                            "No Diary found",
                                                                            style:
                                                                                GoogleFonts.wixMadeforDisplay(
                                                                              color: tBlack,
                                                                              fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                              fontWeight: FontWeight.w500,
                                                                            ),
                                                                          )),
                                                                        )
                                                                      // ignore: unnecessary_null_comparison
                                                                      : upcomingDairy ==
                                                                              null
                                                                          ? Container(
                                                                              padding: EdgeInsets.all(10),
                                                                              child: SpinKitRotatingCircle(
                                                                                color: Colors.white,
                                                                                // size: loaderWidth ,
                                                                              ),
                                                                            )
                                                                          : Column(
                                                                              children: [
                                                                                Container(
                                                                                  height: 10.h,
                                                                                  child: Center(
                                                                                    child: ConstrainedBox(
                                                                                      constraints: BoxConstraints(
                                                                                        maxHeight: 10.sp * 5, // This sets the height for 4 lines of text
                                                                                      ),
                                                                                      child: upcomingDairy.isNotEmpty && upcomingDairy.length > 0
                                                                                          ? SingleChildScrollView(
                                                                                              child: Column(
                                                                                                children: [
                                                                                                  HtmlWidget(
                                                                                                    upcomingDairy[0]['student_dairy_details']['subject'].toString(), // Access index 1
                                                                                                    textStyle: GoogleFonts.wixMadeforDisplay(
                                                                                                      color: tBlack,
                                                                                                      fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                                                      fontWeight: FontWeight.w600,
                                                                                                    ),
                                                                                                  ),
                                                                                                  HtmlWidget(
                                                                                                    upcomingDairy[0]['student_dairy_details']['dairy'].toString(), // Access index 1
                                                                                                    textStyle: GoogleFonts.wixMadeforDisplay(
                                                                                                      color: tBlack,
                                                                                                      fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                                                      fontWeight: FontWeight.w500,
                                                                                                    ),
                                                                                                  ),
                                                                                                ],
                                                                                              ),
                                                                                            )
                                                                                          : Text(
                                                                                              'No Diary available',
                                                                                              style: GoogleFonts.wixMadeforDisplay(
                                                                                                color: tBlack,
                                                                                                fontSize: isTab(context) ? 8.sp : 10.sp,
                                                                                                fontWeight: FontWeight.w500,
                                                                                              ),
                                                                                            ), // Fallback text if data is not available
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                                GestureDetector(
                                                                                  onTap: () {
                                                                                    Estu.navigateTo(
                                                                                        context,
                                                                                        DairyPage(
                                                                                          studntDetails: widget.studntDetails,
                                                                                        ));
                                                                                    // Estu.navigateTo(
                                                                                    //   context,
                                                                                    //   UpcomingDiaryPage(studntDetails: widget.studntDetails),
                                                                                    // );
                                                                                  },
                                                                                  child: Container(
                                                                                    margin: EdgeInsets.symmetric(vertical: 0),
                                                                                    child: Row(
                                                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                                                      children: [
                                                                                        Text(
                                                                                          "View all",
                                                                                          style: GoogleFonts.wixMadeforDisplay(
                                                                                            color: tBlack,
                                                                                            fontSize: isTab(context) ? 9.sp : 12.sp,
                                                                                            fontWeight: FontWeight.w500,
                                                                                          ),
                                                                                        ),
                                                                                        SizedBox(
                                                                                          width: 2.w,
                                                                                        ),
                                                                                        Image.asset(Images.HOME_LEFT_HORIZONAT_ARROW, scale: isTab(context) ? 3 : 3.5)
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                )
                                                                              ],
                                                                            ),
                                                                  SizedBox(
                                                                    height:
                                                                        0.5.h,
                                                                  ),
                                                                ],
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 2.w,
                                                    ),
                                                    Flexible(
                                                      flex: 6,
                                                      child: Container(
                                                          // decoration: BoxDecoration(
                                                          //     borderRadius:
                                                          //         BorderRadius
                                                          //             .circular(
                                                          //                 20),
                                                          //     color: tViolet
                                                          //         .withOpacity(
                                                          //             0.3)),
                                                          // width: double.infinity,
                                                          // child: Column(
                                                          //   children: [
                                                          //     Row(
                                                          //       mainAxisAlignment:
                                                          //           MainAxisAlignment
                                                          //               .start,
                                                          //       children: [
                                                          //         Container(
                                                          //           padding: EdgeInsets.symmetric(
                                                          //               vertical:
                                                          //                   18,
                                                          //               horizontal:
                                                          //                   18),
                                                          //           decoration:
                                                          //               BoxDecoration(
                                                          //                   color:
                                                          //                       tViolet,
                                                          //                   borderRadius:
                                                          //                       BorderRadius.only(
                                                          //                     bottomLeft:
                                                          //                         Radius.circular(10),
                                                          //                     bottomRight:
                                                          //                         Radius.circular(20),
                                                          //                     topLeft:
                                                          //                         Radius.circular(20),
                                                          //                     topRight:
                                                          //                         Radius.circular(10),
                                                          //                   )),
                                                          //           child: Image
                                                          //               .asset(
                                                          //             Images
                                                          //                 .HOME_HOLIDAY,
                                                          //             scale: isTab(
                                                          //                     context)
                                                          //                 ? 4
                                                          //                 : 5.2,
                                                          //           ),
                                                          //         ),
                                                          //         Container(
                                                          //             width: 25.w,
                                                          //             margin: EdgeInsets
                                                          //                 .only(
                                                          //                     left:
                                                          //                         8),
                                                          //             child: Text(
                                                          //               "Holidays and Events",
                                                          //               style: GoogleFonts
                                                          //                   .amaranth(
                                                          //                 color:
                                                          //                     tWhite,
                                                          //                 fontSize: isTab(context)
                                                          //                     ? 11.sp
                                                          //                     : 13.sp,
                                                          //                 fontWeight:
                                                          //                     FontWeight.w700,
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     ),
                                                          //     Padding(
                                                          //       padding: EdgeInsets
                                                          //           .symmetric(
                                                          //         horizontal: 20,
                                                          //       ),
                                                          //       child: Column(
                                                          //         children: [
                                                          //           resNok ==
                                                          //                   'NOK'
                                                          //               ? Container(
                                                          //                   height:
                                                          //                       13.0.h,
                                                          //                   child:
                                                          //                       Center(child: Text("No Holidays and Events found")),
                                                          //                 )
                                                          //               : assessmentList ==
                                                          //                       null
                                                          //                   ? Container(
                                                          //                       padding: EdgeInsets.all(10),
                                                          //                       child: SpinKitRotatingCircle(
                                                          //                         color: Colors.white,
                                                          //                         // size: loaderWidth ,
                                                          //                       ),
                                                          //                     )
                                                          //                   : Column(
                                                          //                       children: [
                                                          //                         Container(
                                                          //                           height: 9.h,
                                                          //                           child: Center(
                                                          //                             child: ConstrainedBox(
                                                          //                               constraints: BoxConstraints(
                                                          //                                 maxHeight: 10.sp * 4, // This sets the height for 4 lines of text
                                                          //                               ),
                                                          //                               child: specialDays.isNotEmpty && specialDays.length > 0
                                                          //                                   ? HtmlWidget(
                                                          //                                       "No Holidays and Events available", // Access index 1
                                                          //                                       // specialDays[0]['assignment_details']['assessment'].toString(), // Access index 1
                                                          //                                       textStyle: GoogleFonts.wixMadeforDisplay(
                                                          //                                         color: tBlack,
                                                          //                                         fontSize: isTab(context) ? 8.sp : 10.sp,
                                                          //                                         fontWeight: FontWeight.w600,
                                                          //                                       ),
                                                          //                                     )
                                                          //                                   : Text('No Holidays and Events available'), // Fallback text if data is not available
                                                          //                             ),
                                                          //                           ),
                                                          //                         ),
                                                          //                         GestureDetector(
                                                          //                           onTap: () {
                                                          //                             // Estu.navigateTo(
                                                          //                             //   context,
                                                          //                             //   AssessmentPage(studentDetails: widget.studntDetails),
                                                          //                             // );
                                                          //                           },
                                                          //                           child: Container(
                                                          //                             margin: EdgeInsets.symmetric(vertical: 5),
                                                          //                             child: Row(
                                                          //                               mainAxisAlignment: MainAxisAlignment.end,
                                                          //                               children: [
                                                          //                                 Text(
                                                          //                                   "View all",
                                                          //                                   style: GoogleFonts.wixMadeforDisplay(
                                                          //                                     color: tBlack,
                                                          //                                     fontSize: isTab(context) ? 10.sp : 12.sp,
                                                          //                                     fontWeight: FontWeight.w500,
                                                          //                                   ),
                                                          //                                 ),
                                                          //                                 SizedBox(
                                                          //                                   width: 2.w,
                                                          //                                 ),
                                                          //                                 Image.asset(Images.HOME_LEFT_HORIZONAT_ARROW, scale: isTab(context) ? 2 : 3.5)
                                                          //                               ],
                                                          //                             ),
                                                          //                           ),
                                                          //                         )
                                                          //                       ],
                                                          //                     ),
                                                          //           SizedBox(
                                                          //             height:
                                                          //                 0.5.h,
                                                          //           ),
                                                          //         ],
                                                          //       ),
                                                          //     )
                                                          //   ],
                                                          // ),

                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            height: 1.h,
                                          ),
                                          Row(
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 0.w),
                                                child: Image.asset(
                                                  Images.HOME_LOGO_IMAGE,
                                                  scale: 6,
                                                ),
                                              ),
                                            ],
                                          ),
                                          // SizedBox(
                                          //   height: 5.h,
                                          // ),
                                          // Image.asset(
                                          //   Images.BOTTOM_TEXT_HOME,
                                          //   scale: isTab(context) ? 3 : 4,
                                          // ),
                                          // SizedBox(
                                          //   height: 3.h,
                                          // )
                                          // NoticeBoard(
                                          //     studntDetails: widget.studntDetails),
                                          // SizedBox(
                                          //     height: isTab(context) ? 2.h : 2.h),
                                          // AssessmentWidget(
                                          //     studntDetails: widget.studntDetails),
                                          // SizedBox(
                                          //     height: isTab(context) ? 2.h : 2.h),
                                          // UpcomingDiary(
                                          //     studntDetails:
                                          //         widget.studntDetails),
                                          // SizedBox(
                                          //     height: isTab(context) ? 2.h : 2.h),
                                          // SpecialDays(
                                          //     studntDetails: widget.studntDetails),
                                          // SizedBox(
                                          //     height: isTab(context) ? 2.h : 2.h),
                                        ],
                                      ),
                                    )
                                  ],
                                )
                              ]);
                        },
                      ),
                    ],
                  ),
                )
              ]),
              // drawer: Drawer(),
            ),
          ],
        ),
      ),
    );
  }
}
