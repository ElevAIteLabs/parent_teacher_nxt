import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';

import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/homePage/homePage.dart';
import 'package:NXT_School_managment_teacher_parent/views/notification/notification.dart';
import 'package:NXT_School_managment_teacher_parent/views/skill_tyro/skill_tyro_homepage.dart';
import 'package:NXT_School_managment_teacher_parent/views/studentprofile/studentprofile.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../api_services/totorixApiServices/totorixApiServices.dart';
import '../api_services/userApi.dart';
import '../globalFuctions/globalFunctions.dart';
// import 'TutotixScreens/Componants/usersubscriptions_screen/subscription_screen.dart';
import 'payfees/feesPaymentPage.dart';
// import 'TutotixScreens/tutorix_screen.dart';
 
//  

class BottomNavigationParent extends StatefulWidget {
  final int? tabIndexId;
  final studntDetails;

  BottomNavigationParent({Key? key, this.tabIndexId, this.studntDetails})
      : super(key: key);

  @override
  _BottomNavigationParentState createState() => _BottomNavigationParentState();
}

class _BottomNavigationParentState extends State<BottomNavigationParent> {
  int tabIndexs = 0;
  int _unreadNoticeCount = 0;

  @override
  void initState() {
    super.initState();
    tabIndexs = widget.tabIndexId ?? 0;
    _fetchUnreadCount();
  }

  Future<void> _fetchUnreadCount() async {
    if (widget.studntDetails == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastSeenStr = prefs.getString('parent_notices_last_seen') ?? '';

      // First time — mark now as seen so all existing notices don't show as unread
      if (lastSeenStr.isEmpty) {
        await prefs.setString(
            'parent_notices_last_seen', DateTime.now().toIso8601String());
        if (mounted) setState(() => _unreadNoticeCount = 0);
        return;
      }

      final DateTime lastSeen = DateTime.parse(lastSeenStr);
      final res = await UserAPI().getAllNotices(
          context, widget.studntDetails['student_id'].toString());
      if (res != null && res['status'] == 'OK' && res['details'] != null) {
        final List notices = res['details'];
        int count = 0;
        for (var n in notices) {
          final raw = (n['created_on'] ?? '').replaceFirst(' ', 'T');
          final createdOn = DateTime.tryParse(raw);
          if (createdOn != null && createdOn.isAfter(lastSeen)) {
            count++;
          }
        }
        if (mounted) setState(() => _unreadNoticeCount = count);
      }
    } catch (e) {
      print('Notice badge error: $e');
    }
  }

  void _onItemTapped(int index) {
    if (index == 2) {
      _markNoticesAsSeen();
    }
    setState(() {
      tabIndexs = index;
    });
  }

  Future<void> _markNoticesAsSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'parent_notices_last_seen', DateTime.now().toIso8601String());
    if (mounted) setState(() => _unreadNoticeCount = 0);
  }

  // var checkSubscriptiondetails;
  // var resNOK;
  // getCheckSubscriptionData() async {
  //   var res = await TotorixApi().checkSubscriptionDetails(
  //       context, widget.studntDetails['student_id'].toString());
  //   if (res['status'] != null && res['status'] == 'OK') {
  //     setState(() {
  //       checkSubscriptiondetails = res['message'];
  //     });
  //     print('checkSubscriptiondetails>>>>>>>>>>>>>>>$checkSubscriptiondetails');
  //   } else {
  //     setState(() {
  //       resNOK = res["status"];
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return handlePop(context);
      },
      child: Scaffold(
        body: AnimatedSwitcher(
          duration: Duration(milliseconds: 250), // Set duration for smooth fade
          switchInCurve: Curves.easeIn,
          switchOutCurve: Curves.easeOut,
          child: Stack(
            key: ValueKey<int>(tabIndexs),
            children: [
              // Add a backdrop blur filter for smoother transition
              _buildTabContent(),
              // BackdropFilter(
              //   filter: ImageFilter.blur(
              //     sigmaX: tabIndexs != 0 ? 3 : 0,
              //     sigmaY: tabIndexs != 0 ? 3 : 0,
              //   ),
              //   child: _buildTabContent(),
              // ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomNavigationBar(),
      ),
    );
  }

  Widget _buildTabContent() {
    // Choose the tab view based on the tabIndexs value
    switch (tabIndexs) {
      case 0:
        return HomeView(studntDetails: widget.studntDetails);
      case 1:
        return FeesPaymentPage(studntDetails: widget.studntDetails);
      case 2:
        return 
        // SkillTyroHomepageScreen();
        
        // checkSubscriptiondetails == null
        //     ? Center(child: CircularProgressIndicator())
        //     : checkSubscriptiondetails['is_subscribed'] == false
        //         ? 
        Notifications(
          studntDetails: widget.studntDetails,
          isFromeBottomNavigation: 'yes');
          
          // ;
      //           : 
                
      //           SubscriptionsScreen(
      //               isFromeBottomNavigation: 'yes',
      //               studntDetails: widget.studntDetails,
      //               onBackToHome: () {
      //                 setState(() {
      //                   tabIndexs = 0; // Set to HomeView
      //                 });
      //               },
      //             );
      // return Notifications(
      //     studntDetails: widget.studntDetails,
      //     isFromeBottomNavigation: 'yes');
      case 3:
        return StudentProfile(studntDetails: widget.studntDetails);
      default:
        return HomeView(studntDetails: widget.studntDetails);
    }
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 2,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: BottomNavigationBar(
        unselectedItemColor: tGray,

        // selectedItemColor: tPrimaryColor,
        selectedItemColor:
            // tabIndexs == 2 ? Color.fromRGBO(95, 11, 108, 1) : 
            tPrimaryColor,
        onTap: _onItemTapped,
        currentIndex: tabIndexs,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: GoogleFonts.amaranth(
          fontWeight: FontWeight.w500,
          fontSize: isTab(context) ? 8.sp : 12.sp,
        ),

        unselectedLabelStyle: GoogleFonts.amaranth(
          fontWeight: FontWeight.w500,
           fontSize: isTab(context) ? 6.sp : 10.sp,
        ),
        iconSize: isTab(context) ? 40 : 30,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        elevation: 0,
        items: [
          _bottomNavigationBarItem(
            icon: Image.asset(
              tabIndexs == 0 ? Images.HOME_BOTTOM : Images.HOME_BOTTOM_TWO,
              width: isTab(context) ? 30: 24,
              height:isTab(context) ? 30: 24,
              color:  tabIndexs == 0 ?tPrimaryColor:tGray,
            ),
            label: 'Home',
          ),
          _bottomNavigationBarItem(
            icon: Image.asset(
              tabIndexs == 1
                  ? Images.HOME_BOTTOM_FEE
                  : Images.HOME_BOTTOM_FEETWO,
              width:isTab(context) ? 30: 24,
              height:isTab(context) ? 30: 24,
                color:  tabIndexs == 1 ?tPrimaryColor:tGray,
            ),
            label: 'Fee',
          ),

          _bottomNavigationBarItem(
            icon: SizedBox(
              width: 32,
              height: 32,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    bottom: 0,
                    child: Image.asset(
                      tabIndexs == 2
                          ? Images.HOME_NOTIFICATION
                          : Images.HOME_NOTIFICATIONTWO,
                      width: 24,
                      height: 24,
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
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        child: Center(
                          child: Text(
                            _unreadNoticeCount > 9 ? '9+' : '$_unreadNoticeCount',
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
            label: 'Notification',
          ),
          // _bottomNavigationBarItem(
          //   icon: Image.asset(
          //     Images.TUTORIX_ICON,
          //     scale: 4,
          //   ),
          //   label: 'Tutorix',
          // ),
          _bottomNavigationBarItem(
            icon: Image.asset(
              tabIndexs == 3
                  ? Images.HOME_PROFILE
                  : Images.HOME_HOME_PROFILETWO,
              width:isTab(context) ? 30: 24,
              height:isTab(context) ? 30: 24,
                color:  tabIndexs == 3 ?tPrimaryColor:tGray,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Future<bool> handlePop(BuildContext context) async {
    switch (tabIndexs) {
      case 0:
        return await Estu.willpopAlert(context);
      case 1:
      case 2:
      case 3:
        setState(() {
          tabIndexs = 0;
        });
        return false;
      default:
        return true;
    }
  }

  BottomNavigationBarItem _bottomNavigationBarItem(
      {required icon, required String label}) {
    return BottomNavigationBarItem(
      icon: icon,
      label: label,
    );
  }
}
