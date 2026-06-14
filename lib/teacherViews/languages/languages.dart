// import 'package:easy_go/globalFuctions/globalFunctions.dart';
// import 'package:easy_go/globalWidgets/buttonwidget.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/imageConstant.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../../constants/constants.dart';
import '../../globalFuctions/globalFunctions.dart';
import '../../globalWidgets/button.dart';

import '../../responsive.dart';
// import '../homePage/homePage.dart';

class ChooseAppLanguageView extends StatefulWidget {
  @override
  State<ChooseAppLanguageView> createState() => _ChooseAppLanguageViewState();
}

enum Fruit { English, Hindi, Kannada, Telugu, Tamil, Malyalam }

class _ChooseAppLanguageViewState extends State<ChooseAppLanguageView> {
  Fruit? _fruit = Fruit.English;

  bool isChecked = false;
  bool hasError = false;
  var resultHolder = 'Checkbox is UN-CHECKED';
  void toggleCheckbox(bool value) {
    if (isChecked == false) {
      setState(() {
        isChecked = true;
        resultHolder = 'Checkbox is CHECKED';
      });
    } else {
      setState(() {
        isChecked = false;
        resultHolder = 'Checkbox is UN-CHECKED';
      });
    }
  }

  List<String> language = [
    'English',
    'Hindi',
    'Kannada',
    'Telugu',
    'Tamil',
    'Malyalam',
  ];
  List<String> languageoverview = [
    'Good morning',
    'शुभ प्रभात',
    'ಶುಭೋದಯ',
    'శుభోదయం',
    'காலை வணக்கம்',
    'സുപ്രഭാതം',
  ];

  @override
  void initState() {
    getAppLang();
    // TODO: implement initState
    super.initState();
  }

  getAppLang() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    setState(() {
      switch (sharedPreferences.getString('language_code_T')) {
        // case 'en_US':

        //   // sharedPreferences.setString('language_code', '');

        //   break;
        case 'hi_IN':
          lang = 1;

          break;
        case 'kn_in':
          lang = 2;
          break;
        case 'tl_in':
          lang = 3;
          break;
        case 'ta_in':
          lang = 4;
          break;
        case 'gu_in':
          lang = 5;
          break;
        case 'ml_in':
          lang = 6;
          break;
        default:
          lang = 0;
      }
    });
  }

  var lang;
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: tBackgraundColor,
        appBar: AppBar(
          scrolledUnderElevation: 0.0,
          elevation: 0.0,
          backgroundColor: tWhite,
          leading: GestureDetector(
              onTap: () {
                Estu.navigateBack(context);
              },
              child: Container(
                  margin: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Image.asset(
                    Images.ARROWLEFT,
                    color: tPrimaryColor,
                    scale: 4,
                  ))),
          centerTitle: true,
          title: Text('language'.tr,
              style: TextStyle(
                  // fontFamily: 'Plus Jakarta Sans',
                  fontSize: isTab(context) ? 10.sp : 14.sp,
                  color: tBlack,
                  fontWeight: FontWeight.w700)),
        ),
        body: Column(children: [
          Expanded(
              child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 2.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "change".tr,
                          style: GoogleFonts.mulish(
                              color: tGray,
                              fontWeight: FontWeight.w600,
                              fontSize: isTab(context) ? 14.sp : 16.sp),
                        ),
                        Text(
                          "app_language".tr,
                          style: GoogleFonts.mulish(
                              color: tBlack,
                              fontWeight: FontWeight.w600,
                              fontSize: isTab(context) ? 16.sp : 19.sp),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          // mainAxisExtent: 10,
                          childAspectRatio: isTab(context) ? 1 / 0.6 : 1 / 0.9,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 5),
                      itemCount: language.length,
                      padding:
                          EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      shrinkWrap: true,
                      physics: ScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        return GestureDetector(
                          onTap: () {
                            print('object');
                            setState(() {
                              lang;
                            });

                            switch (index) {
                              case 0:
                                setState(() {
                                  _fruit = Fruit.English;
                                });

                                break;
                              case 1:
                                setState(() {
                                  _fruit = Fruit.Hindi;
                                });

                                break;
                              case 2:
                                setState(() {
                                  _fruit = Fruit.Kannada;
                                });
                                break;
                              case 3:
                                setState(() {
                                  _fruit = Fruit.Telugu;
                                });
                                break;
                              case 4:
                                setState(() {
                                  _fruit = Fruit.Tamil;
                                });
                                break;
                              case 5:
                                setState(() {
                                  _fruit = Fruit.Malyalam;
                                });
                                break;

                              default:
                            }

                            setState(() {
                              lang = index;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 15, horizontal: 16),
                            margin: EdgeInsets.symmetric(vertical: 5),
                            decoration: BoxDecoration(
                              boxShadow: [tBoxShadow],
                              // color: lang == index ? tSecondary : tWhite,
                              color: tWhite,
                              borderRadius: BorderRadius.circular(8),
                              // boxShadow: [
                              //   lang == index
                              //       ? BoxShadow(
                              //           color: Color(0x23000000),
                              //           blurRadius: 4,
                              //           offset: Offset(0, 1),
                              //         )
                              //       : BoxShadow(
                              //           color: tWhite,
                              //           blurRadius: 0,
                              //           offset: Offset(0, 1))
                              // ]
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  languageoverview[index].toString(),
                                  style: TextStyle(
                                      color: lang == index ? tBlack : tBlack,
                                      fontSize: isTab(context) ? 10.sp : 12.sp,
                                      fontWeight: lang == index
                                          ? FontWeight.w700
                                          : FontWeight.w500),
                                ),
                                Text(
                                  language[index].toString(),
                                  style: TextStyle(
                                      color: lang == index ? tBlack : tBlack,
                                      fontSize: isTab(context) ? 10.sp : 12.sp,
                                      fontWeight: lang == index
                                          ? FontWeight.w700
                                          : FontWeight.w500),
                                ),

                                Spacer(),
                                lang == index
                                    ? GestureDetector(
                                        onTap: () {
                                          (Fruit? value) {
                                            setState(() {
                                              _fruit = value;
                                            });
                                          };
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 2.2.w,
                                              vertical: 0.4.h),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              color: tPrimaryColor),
                                          child: Text(
                                            "Selected",
                                            style: GoogleFonts.mulish(
                                                color: tWhite,
                                                fontWeight: FontWeight.w500,
                                                fontSize: isTab(context)
                                                    ? 10.sp
                                                    : 12.sp),
                                          ),
                                        ))
                                    : Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 1.5.w, vertical: 0.2.h),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            border: Border.all(
                                                color: tPrimaryColor,
                                                width: 1)),
                                        child: Text(
                                          "Select",
                                          style: GoogleFonts.mulish(
                                              color: tPrimaryColor,
                                              fontWeight: FontWeight.w500,
                                              fontSize: isTab(context)
                                                  ? 10.sp
                                                  : 12.sp),
                                        ),
                                      )
                                // ? Container(
                                //     child: Transform.scale(
                                //       scale: 1.0,
                                //       child: Checkbox(
                                //         autofocus: true,

                                //         side: MaterialStateBorderSide
                                //             .resolveWith(
                                //           (states) => BorderSide(
                                //             width: 1.0,
                                //           ),
                                //         ),
                                //         focusColor: tGray,
                                //         shape: RoundedRectangleBorder(
                                //             borderRadius:
                                //                 BorderRadius.circular(
                                //                     1.80)),
                                //         value: isChecked,

                                //         onChanged: (value) {
                                //           toggleCheckbox(value!);
                                //         },
                                //         activeColor: tBlack,
                                //         checkColor: Colors.white,

                                //       ),
                                //     ),
                                //   )
                                // : Container()
                              ],
                            ),
                          ),
                        );
                      }),
                ],
              ),
            ),
          )),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: SizedBox(
                  width: isTab(context) ? 45.w : 55.w,
                  height: isTab(context) ? 5.5.h : 6.2.h,
                  child: Button(
                    borderSide: BorderSide(color: tPrimaryColor),
                    borderRadius: 12.0,
                    color: tPrimaryColor,
                    textcolor: Colors.white,
                    bottonText: "Set Language".tr,
                    // child: Text(
                    //   "Set Language".tr,
                    //   style: TextStyle(
                    //     letterSpacing: 1,
                    //     color: tWhite,
                    //     fontWeight: FontWeight.w700,
                    //     fontSize: isTab(context) ? 10.sp : 16.sp,
                    //   ),
                    // ),
                    onTap: (startLoading, stopLoading, btnState) async {
                      SharedPreferences sharedPreferences =
                          await SharedPreferences.getInstance();
                      setState(() {
                        sharedPreferences.setString('moduleType', 'T');
                      });
                      switch (_fruit) {
                        case Fruit.English:
                          Get.updateLocale(const Locale('en', 'US'));
                          sharedPreferences.setString(
                              'language_code_T', 'en_US');
                          break;
                        case Fruit.Hindi:
                          Get.updateLocale(const Locale('hi', 'IN'));
                          sharedPreferences.setString(
                              'language_code_T', 'hi_IN');
                          break;
                        case Fruit.Kannada:
                          Get.updateLocale(const Locale('kn', 'IN'));
                          sharedPreferences.setString(
                              'language_code_T', 'kn_in');
                          break;
                        case Fruit.Telugu:
                          Get.updateLocale(const Locale('tl', 'IN'));
                          sharedPreferences.setString(
                              'language_code_T', 'tl_in');
                          break;
                        case Fruit.Tamil:
                          Get.updateLocale(const Locale('ta', 'IN'));
                          sharedPreferences.setString(
                              'language_code_T', 'ta_in');
                          break;
                        case Fruit.Malyalam:
                          Get.updateLocale(const Locale('ml', 'IN'));
                          sharedPreferences.setString(
                              'language_code_T', 'ml_in');
                          break;
                        default:
                      }
                      Estu.navigateBack(context);
                    },
                  )),
            ),
          ),
          SizedBox(
            height: 2.h,
          )
        ]));
  }
}
