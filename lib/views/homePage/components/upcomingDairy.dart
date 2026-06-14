import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../constants/constants.dart';
import '../../../responsive.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';

class UpcomingDiaryPage extends StatefulWidget {
  const UpcomingDiaryPage({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<UpcomingDiaryPage> createState() => _UpcomingDiaryPageState();
}

class _UpcomingDiaryPageState extends State<UpcomingDiaryPage> {
  var upcomingDairy;
  var resNok;

  fetchUpcomingDairy() async {
    var response = await UserAPI().getUpcomingDairy(
        context, widget.studntDetails['student_id'].toString());
    if (response != null && response['status'] == 'OK') {
      setState(() {
        upcomingDairy = response['details'];
      });
    } else {
      resNok = response['status'];
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    fetchUpcomingDairy();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: globalAppBar(context, "Upcoming Diary"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 3.h),
        child: resNok == 'NOK'
            ? _noUpcomingDiary()
            : upcomingDairy == null
                ? Center(child: _loadingWidget())
                : _diaryList(),
      ),
    );
  }

  Widget _noUpcomingDiary() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: tWhite,
        boxShadow: [tBoxShadow],
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: Colors.white),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                'upcoming_diary'.tr,
                style: TextStyle(
                  fontSize: isTab(context) ? 9.sp : 12.sp,
                  color: tGray,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Divider(
            color: tDivider,
            height: isTab(context) ? 3.h : 3.h,
          ),
          Text('no_upcoming_diary_found'.tr),
        ],
      ),
    );
  }

  Widget _loadingWidget() {
    return CircularProgressIndicator(
      color: Colors.blue,
    );
  }

  Widget _diaryList() {
    return GestureDetector(
      onTap: () {
        print('hereee');
        print(
          upcomingDairy[0]['student_dairy_details']['dairy'],
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 3.h),
        decoration: BoxDecoration(
          color: tWhite,
          boxShadow: [tBoxShadow],
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(color: Colors.white),
        ),
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: upcomingDairy.length,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            var dairy = upcomingDairy[index];
            return Column(
              children: [
                Text(
                  "Subject : " + dairy['student_dairy_details']['subject'],
                  style: TextStyle(
                    fontSize: isTab(context) ? 9.sp : 11.sp,
                    color: tBlack,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline, // Add underline
                  ),
                ),
                SizedBox(
                  height: 0.5.h,
                ),
                ExpandableText(
                  text: dairy['student_dairy_details']['dairy'],
                  max: 0.8,
                ),
                SizedBox(height: isTab(context) ? 2.h : 2.h),
                Center(
                  child: dairy['student_dairy_details']['document'].isNotEmpty
                      ? ElevatedButton(
                          onPressed: () async {
                            if (await canLaunch(
                                dairy['student_dairy_details']['document'])) {
                              await launch(
                                  dairy['student_dairy_details']['document']);
                            } else {
                              // throw 'Could not launch $documentUrl';
                            }
                          },
                          child: Text('Download'),
                        )
                      : SizedBox.shrink(), // Hides the button if URL is empty
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "submission_on".tr +
                          " " +
                          dairy['student_dairy_details']['submission_date'],
                      style: TextStyle(
                        fontSize: isTab(context) ? 9.sp : 11.sp,
                        color: tBlack,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
          separatorBuilder: (context, index) {
            return Divider(color: tLightGray);
          },
        ),
      ),
    );
  }
}

class ExpandableText extends StatefulWidget {
  final String text;
  final double max;
  const ExpandableText({Key? key, required this.text, required this.max})
      : super(key: key);

  @override
  _ExpandableTextState createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool isOpen = false;

  @override
  Widget build(BuildContext context) {
    return isOpen
        ? RichText(
            textAlign: TextAlign.start,
            text: TextSpan(
              children: [
                TextSpan(
                  text: widget.text,
                  style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w400,
                      color: tBlack,
                      fontSize: isTab(context) ? 8.sp : 10.sp),
                ),
                WidgetSpan(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        isOpen = !isOpen;
                      });
                    },
                    child: Text("View Less", style: TextStyle(color: tBlue)),
                  ),
                ),
              ],
            ),
          )
        : RichText(
            textAlign: TextAlign.start,
            text: TextSpan(
              children: [
                TextSpan(
                  text: widget.text.substring(
                          0, (widget.text.length * widget.max).toInt()) +
                      "...",
                  style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w400,
                      color: tBlack,
                      fontSize: isTab(context) ? 8.sp : 10.sp),
                ),
                WidgetSpan(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        isOpen = !isOpen;
                      });
                    },
                    child: Text("View more", style: TextStyle(color: tBlue)),
                  ),
                ),
              ],
            ),
          );
  }
}
