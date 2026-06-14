import 'package:NXT_School_managment_teacher_parent/addmition-inquiry/addmition_inquiry_page.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/logiPage/loginPage.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/logiPage/loginPage.dart';
import 'package:NXT_School_managment_teacher_parent/views/logiPage/loginPage.dart';
import 'package:NXT_School_managment_teacher_parent/views/skill_tyro/componants/skilltyro_Congratulations_Screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'api_services/userApi.dart';
import 'constants/teacherConstants/imageConstant.dart';
import 'globalWidgets/text_widget.dart';
import 'package:figma_squircle/figma_squircle.dart';

import 'views/skill_tyro/skill_tyro_homepage.dart';

// import 'views/logiPage/loginPage.dart';

class AppTypeScreen extends StatefulWidget {
  const AppTypeScreen({Key? key});

  @override
  State<AppTypeScreen> createState() => _AppTypeScreenState();
}

class _AppTypeScreenState extends State<AppTypeScreen> {
  @override
  void initState() {
    print('here');
    getAppTypeBannersDetails();

    super.initState();
  }

  var BannerRes;
  getAppTypeBannersDetails() async {
    var response = await UserAPI().getAppTypeBanners(context);

    if (response != null) {
      print('Response is not null');
      setState(() {
        BannerRes = response['data'];
        print('BannerRes>>>>>>>>>$BannerRes');
      });
    } else {
      print('response>>>>>>>>>>$response');
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () {
          return Estu.willpopAlert(context);
        },
        child: Scaffold(
            body: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              child: Column(
                children: [
                  Flexible(
                    flex: 8, // First Container with flex 6
                    child:
                        // Text("")

                        BannerRes == null || BannerRes['image'] == null
                            ? Image.asset('assets/images/splashScreen.png')
                            : Container(
                                //  width: double.infinity,  // Ensure the container fills the available width
                                height:
                                    MediaQuery.of(context).size.height * 0.5,
                                width: isTab(context)
                                    ? MediaQuery.of(context).size.width
                                    : null,
                                // decoration: BoxDecoration(
                                //   image: DecorationImage(
                                //     image:
                                //     NetworkImage(
                                //         "https://static1.makeuseofimages.com/wordpress/wp-content/uploads/2023/02/ai-image-generators.jpg"),
                                //     fit: BoxFit.fill,
                                //   ),
                                // ),
                                child: CachedNetworkImage(
                                    imageUrl: BannerRes['image'] ?? '',
                                    fit: BoxFit.fill,
                                    progressIndicatorBuilder:
                                        (context, url, downloadProgress) =>
                                            SpinKitThreeBounce(
                                              size: 10,
                                              color: tSecondaryColor,
                                            ),
                                    errorWidget: (context, url, error) =>
                                        Image.asset(
                                            'assets/images/splashScreen.png')),
                              ),
                  ),
                  Flexible(
                    child: Container(
                        // decoration: BoxDecoration(
                        //   image: DecorationImage(
                        //     image: AssetImage('assets/images/Diwali Banner.png'),
                        //     fit: BoxFit.fill,
                        //   ),
                        // ),
                        ),
                  ),
                ],
              ),
            ),
            Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                    height: MediaQuery.of(context).size.height * 0.55,
                    padding: EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            children: [
                              Image.asset(
                                Images.Logo,
                                height: 15.h,
                                width: 45.w,
                                // color: tWhite,
                              ),
                              SizedBox(
                                height: isTab(context) ? 10 : 3.h,
                              ),
                              Text(
                                'Welcome!',
                                style: GoogleFonts.amaranth(
                                  color: tPrimaryColor,
                                  fontSize: isTab(context) ? 16.sp : 26.sp,
                                  fontWeight: FontWeight.w900,
                                ),
                                // style: TextStyle(
                                //   fontSize: isTab(context) ? 15.sp : 20.sp,
                                //   color: tBlack,
                                //   fontWeight: FontWeight.w800,
                                // ),
                              ),
                              // SizedBox(height: 2.h,),
                            ],
                          ),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "Who's logging in ?",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'WixMadefor',
                                    fontSize: isTab(context) ? 10.sp : 15.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(
                                  text: "Parent or \nTeacher?",
                                  style: TextStyle(
                                    fontFamily: 'WixMadefor',
                                    color: tPrimaryColor,
                                    fontSize: isTab(context) ? 10.sp : 15.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              GestureDetector(
                                onTap: () async {
                                  SharedPreferences storage =
                                      await SharedPreferences.getInstance();
                                  setState(() {
                                    storage.setString('moduleType', 'P');
                                  });
                                  Estu.navigateTo(context, LoginPage());
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: isTab(context) ? 1.8.h : 2.6.h),
                                  // decoration: BoxDecoration(
                                  //     color: tPrimaryColor,
                                  //     boxShadow: [tButtonBoxShadow],
                                  //     borderRadius: BorderRadius.circular(20)),
                                  decoration: ShapeDecoration(
                                    color: tPrimaryColor,
                                    // shadows: [tButtonBoxShadow],
                                    shape: SmoothRectangleBorder(
                                      borderRadius: SmoothBorderRadius(
                                        cornerRadius: isTab(context) ? 10 : 20,
                                        cornerSmoothing: 1.0,
                                      ),
                                    ),
                                  ),
                                  child: TextWidget(
                                    text: 'Parent/Student',
                                    fontSize: isTab(context) ? 10.sp : 14.sp,
                                    color: tWhite,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  SharedPreferences storage =
                                      await SharedPreferences.getInstance();
                                  setState(() {
                                    storage.setString('moduleType', 'T');
                                  });
                                  Estu.navigateTo(context, LoginScreen());
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal:40,
                                      vertical: isTab(context) ?2.h : 2.6.h),
                                  decoration: ShapeDecoration(
                                    color: tPrimaryColor,
                                    // shadows: [tButtonBoxShadow],
                                    shape: SmoothRectangleBorder(
                                      borderRadius: SmoothBorderRadius(
                                        cornerRadius: isTab(context) ? 10 : 20,
                                        cornerSmoothing: 1.0,
                                      ),
                                    ),
                                  ),
                                  child: TextWidget(
                                    text: 'Teacher',
                                    fontSize: isTab(context) ? 10.sp : 14.sp,
                                    color: tWhite,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              print("eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
                              // Estu.navigateTo(context, SkillTyroCongratulationsScreen());
                              // Estu.navigateTo(
                              //     context, SkillTyroHomepageScreen());
                              Estu.navigateTo(context, AddmitionInquaryPage());

                              print("eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 22,
                                  vertical: isTab(context) ? 1.8.h : 0.9.h),

                              child: TextWidget(
                                text: 'Admission Enquiry',
                                fontSize: isTab(context) ? 8.sp : 10.sp,
                                color: tPrimaryColor,
                                fontWeight: FontWeight.w600,
                              ),

                              //  Row(
                              //   children: [
                              //     // Icon(Icons.format_indent_increase,size:isTab(context)?16: 20,),
                              //     TextWidget(
                              //       text: 'Admission Inquiry',
                              //       fontSize: isTab(context) ? 8.sp : 10.sp,
                              //       color: tPrimaryColor,
                              //       fontWeight: FontWeight.w600,
                              //     ),
                              //   ],
                              // ),
                            ),
                          )
                          // GestureDetector(
                        ]))),
          ],
        )));
  }
}
