import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/notification_teacher/notification_page.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/myProfile/myProfile.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/timeTable.dart/timeTable.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import '../../api_services/teacherApiServices/userApi.dart';
import '../../constants/imageConstant.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../providers/teacherProviders/homeProvider.dart';

class BottomNavigation extends StatefulWidget {
  BottomNavigation({
    Key? key,
    this.tabIndexId,
    this.tabIndex,
  }) : super(key: key);

  final tabIndexId;
  final tabIndex;
  @override
  _BottomNavigationState createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  var tabIndexs = 0;
  int _unreadNoticeCount = 0;

  void checkBottomIndex() {
    setState(() {
      tabIndexs = widget.tabIndexId != null ? widget.tabIndexId : 0;
    });
  }

  @override
  void initState() {
    super.initState();
    checkBottomIndex();
    _fetchUnreadCount();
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
        final List notices = res['details'];
        int count = 0;
        for (var n in notices) {
          final raw = (n['created_on'] ?? '').replaceFirst(' ', 'T');
          final createdOn = DateTime.tryParse(raw);
          if (createdOn != null && createdOn.isAfter(lastSeen)) count++;
        }
        if (mounted) setState(() => _unreadNoticeCount = count);
      }
    } catch (e) {
      print('Notice badge error: $e');
    }
  }

  Future<void> _markNoticesAsSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'teacher_notices_last_seen', DateTime.now().toIso8601String());
    if (mounted) setState(() => _unreadNoticeCount = 0);
  }

  void _onItemTapped(int index) {
    if (index == 2) _markNoticesAsSeen();
    setState(() {
      tabIndexs = index;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (BuildContext context) =>
              BottomNavigation(tabIndexId: tabIndexs),
        ),
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => tabIndexs == 0
          ? Estu.willpopAlert(context)
          : tabIndexs == 1
              ? Estu.forceNavigateTo(
                  context, BottomNavigation(tabIndex: 1, tabIndexId: 0))
              : tabIndexs == 2
                  ? Estu.forceNavigateTo(
                      context,
                      BottomNavigation(
                        tabIndexId: 0,
                        tabIndex: 0,
                      ))
                  : tabIndexs == 3
                      ? Estu.forceNavigateTo(
                          context,
                          BottomNavigation(
                            tabIndexId: 0,
                            tabIndex: 0,
                          ))
                      : null,
      child: Scaffold(
        body: Consumer<HomeProvider>(builder: (context, homeProvider, _) {
          return Stack(
            children: [
              IndexedStack(
                index: tabIndexs,
                children: [
                  HomePageView(),
                  timetable(
                    isFromeBottomNavigationteacher: 'yes',
                    isInClassDetails: homeProvider.enabledClassDetails,
                  ),
                  Notifications(isFromeBottomNavigationteacher: 'yes'),
                  MyProfile(
                    isFromTeacher: true,
                  ),
                ],
              ),
            ],
          );
        }),
        bottomNavigationBar: Container(
          height: isTab(context) ? 8.h : 7.5.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15)),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color:
                    Colors.grey.withOpacity(0.5), // shadow color with opacity
                spreadRadius: 2, // how much the shadow spreads
                blurRadius: 8, // how blurry the shadow is
                offset: Offset(
                    0, 3), // horizontal and vertical offset of the shadow
              ),
            ],
          ),
          child: BottomNavigationBar(
            unselectedItemColor: tGray,
            selectedItemColor: tPrimaryColor,
            onTap: _onItemTapped,

            currentIndex: tabIndexs,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            selectedFontSize: isTab(context) ? 6.sp : 8.sp,
            unselectedFontSize: isTab(context) ? 6.sp : 8.sp,
            iconSize: isTab(context) ? 60 : 30,
            selectedLabelStyle:   GoogleFonts.wixMadeforDisplay(
                                                                                      color: tBlack,
                                                                                      fontSize: isTab(context) ? 7.sp : 9.sp,
                                                                                      fontWeight: FontWeight.w700,
                                                                                    ),
            // selectedIconTheme: IconThemeData(
            //   size: 30, // Adjust icon size
            //   color: Colors.blue, // Change icon color when selected
            //   opacity: 1.0, // Adjust opacity
            // ),
            // unselectedIconTheme: IconThemeData(
            //   size: 24, // Adjust icon size
            //   color: Colors.grey, // Color of unselected icons
            //   opacity: 0.7,
            // ),
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors
                .transparent, // set to transparent to use Container's background
            elevation: 0, // remove BottomNavigationBar's built-in shadow
            items: [
              _bottomNavigationBarItem(
                icon: Image.asset(
                  tabIndexs == 0 ? Images.HOME_BOTTOM : Images.HOME_BOTTOM_TWO,
                  width: isTab(context) ? 50 : 24,
                           color: tabIndexs == 0 ?  tPrimaryColor:tGray,
                  height: isTab(context) ? 50 : 24,
                ),
                label: 'Home',
              ),
              _bottomNavigationBarItem(
                icon: Image.asset(
                  tabIndexs == 1
                      ? Images.HOME_BOTTOM_FEE
                      : Images.HOME_BOTTOM_FEETWO,
                  width: isTab(context) ? 50 : 24,
                 color: tabIndexs ==1 ?  tPrimaryColor:tGray,
                  height: isTab(context) ? 50 : 24,
                ),
                label: 'Time Table',
              ),
              _bottomNavigationBarItem(
                icon: SizedBox(
                  width: isTab(context) ? 62 : 32,
                  height: isTab(context) ? 62 : 32,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        bottom: 0,
                        child: Image.asset(
                          tabIndexs == 2
                              ? Images.HOME_NOTIFICATION
                              : Images.HOME_NOTIFICATIONTWO,
                          width: isTab(context) ? 50 : 24,
                          height: isTab(context) ? 50 : 24,
                          color: tabIndexs == 2 ? tPrimaryColor : tGray,
                        ),
                      ),
                      if (_unreadNoticeCount > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: Colors.white, width: 1.5),
                            ),
                            child: Center(
                              child: Text(
                                _unreadNoticeCount > 9
                                    ? '9+'
                                    : '$_unreadNoticeCount',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 7,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                label: 'Notifications',
              ),
              _bottomNavigationBarItem(
                icon: Image.asset(
                  tabIndexs == 3
                      ? Images.HOME_PROFILE
                      : Images.HOME_HOME_PROFILETWO,
                  width: isTab(context) ? 50 : 24,
                           color: tabIndexs == 3 ?  tPrimaryColor:tGray,
                  height: isTab(context) ? 50 : 24,
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }

  handlePop(BuildContext context) async {
    switch (tabIndexs) {
      case 0:
        return Estu.willpopAlert(context);
      case 1:
      case 2:
      case 3:
        setState(() {
          tabIndexs = 0;
        });
        return false;
      default:
        return null;
    }
  }

  _bottomNavigationBarItem({required icon, required String label}) {
    return BottomNavigationBarItem(
      icon: icon,
      label: label,
    );
  }
}
