import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class AssessmentCard extends StatefulWidget {
  const AssessmentCard({Key? key, this.upcomingAssessment}) : super(key: key);
  final upcomingAssessment;
  @override
  State<AssessmentCard> createState() => _AssessmentCardState();
}

class _AssessmentCardState extends State<AssessmentCard> {
  @override
  Widget build(BuildContext context) {
    // Check if upcomingAssessment and its details are not null
    final assessmentDetails = widget.upcomingAssessment?['assignment_details'];
    final subjectName = assessmentDetails?['subject_name'] ?? 'No Subject';
    final assessmentText =
        assessmentDetails?['assessment'] ?? 'No Assessment Info';
    final documentUrl = assessmentDetails?['document'] ?? '';
    final submissionDate = assessmentDetails?['submission_date'] ?? 'No Date';

    return Column(
      children: [
        Text(
          "Subject : " + subjectName,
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
          text: assessmentText, // Safely handle assessment text
          max: 0.8,
        ),
       
        Center(
          child: documentUrl.isNotEmpty
              ? ElevatedButton(
                  onPressed: () async {
                    if (await canLaunch(documentUrl)) {
                      await launch(documentUrl);
                    } else {
                      throw 'Could not launch $documentUrl';
                    }
                  },
                  child: Text('Download'),
                )
              : SizedBox.shrink(), // Hides the button if URL is empty
        ),
        SizedBox(
          height: 2.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              submissionDate, // Safely handle submission date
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
        ? SizedBox(
            child: Align(
                alignment: Alignment.centerLeft,
                child: RichText(
                  textAlign: TextAlign.start,
                  text: TextSpan(children: [
                    TextSpan(
                      text: widget.text,
                      style: GoogleFonts.nunito(
                          fontWeight: FontWeight.w400,
                          color: tBlack,
                          fontSize: isDesktop(context)
                              ? 3.sp
                              : isTab(context)
                                  ? 8.sp
                                  : 10.sp),
                    ),
                    WidgetSpan(
                      child: InkWell(
                          onTap: () {
                            setState(() {
                              isOpen = !isOpen;
                            });
                          },
                          child: Text("View Less",
                              style: TextStyle(color: tBlue))),
                    )
                  ]),
                )))
        : Align(
            alignment: Alignment.centerLeft,
            child: RichText(
              textAlign: TextAlign.start,
              text: TextSpan(children: [
                TextSpan(
                  text: widget.text.substring(
                          0,
                          int.parse(
                              "${(widget.text.length * widget.max).toInt()}")) +
                      "...",
                  style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w400,
                      color: tBlack,
                      fontSize: isDesktop(context)
                          ? 3.sp
                          : isTab(context)
                              ? 8.sp
                              : 10.sp),
                ),
                WidgetSpan(
                  child: InkWell(
                      mouseCursor: SystemMouseCursors.click,
                      onTap: () {
                        setState(() {
                          isOpen = !isOpen;
                        });
                      },
                      child: Text("View more", style: TextStyle(color: tBlue))),
                )
              ]),
            ),
          );
  }
}
