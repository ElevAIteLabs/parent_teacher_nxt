import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';
// import 'package:flutter_html/flutter_html.dart';
// import 'package:flutter_web_browser/flutter_web_browser.dart';
// import 'package:sizer/sizer.dart';
import '../../../constants/imageConstant.dart';
import '../../../globalFuctions/globalFunctions.dart';

class MarksheetDetailsPage extends StatefulWidget {
  final String examName; // Add your first parameter
  final int examId; // Add your second parameter (for example)
  final int studentId; // Add your second parameter (for example)

  const MarksheetDetailsPage({
    super.key,
    required this.examName,
    required this.examId,
    required this.studentId,
  });

  @override
  State<MarksheetDetailsPage> createState() => _MarksheetDetailsPageState();
}

class _MarksheetDetailsPageState extends State<MarksheetDetailsPage> {
  String errorMessage = '';
  bool isLoading = true;
  bool hasError = false; // New state variable for error handling
  var parentexamTable = {
    'x_axis': [],
    'data': [],
  };

  @override
  void initState() {
    super.initState();

    geParentExamTable();
  }

  Future<void> geParentExamTable() async {
    setState(() {
      isLoading = true;
      hasError = false; // Reset error state before the API call
      errorMessage = ''; // Reset error message before the API call
    });

    try {
      var res = await UserAPI().geParentExamTabel(
        context,
        widget.studentId.toString(),
        widget.examId.toString(),
      );

      print('API Response: ' + res.toString());

      if (res != null && res['status'] == 'OK') {
        setState(() {
          parentexamTable = {
            'x_axis': List<dynamic>.from(res['message']['x_axis'] ?? []),
            'data': List<dynamic>.from(res['message']['data'] ?? []),
          };
          isLoading = false;
        });
        print('Parent Exam Table: $parentexamTable');
      } else {
        setState(() {
          hasError = true; // Set error state to true
          errorMessage =
              res != null ? 'Error: ${res['status']}' : 'Unknown Error';
          parentexamTable = {
            'x_axis': [],
            'data': [],
          }; // Reset to default empty structure
          isLoading = false;
        });
        print('Error: ${res != null ? res['status'] : 'NOK'}');
      }
    } catch (e) {
      setState(() {
        hasError = true; // Set error state to true
        errorMessage = 'Exception caught: $e';
        isLoading = false;
      });
      print('Exception caught: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          scrolledUnderElevation: 0.0,
          titleSpacing: 0,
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
                  scale: 4,
                  color: tPrimaryColor,
                )),
          ),
          backgroundColor: tWhite,
          title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  widget.examName.toString(),
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: tBlack,
                      fontSize: isTab(context) ? 10.sp : 14.sp),
                ),
              ])),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : hasError
              ? Center(
                  child: Lottie.asset(
                    Images.NO_DATA_LOTTIE,
                  ),
                )
              : Column(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        // final String id = "386";
                        final String id = widget.studentId.toString();
                        // final String examids = "3";
                        final String examids = widget.examId.toString();
                        final String url =
                            'https://app.nxtschools.com/site/generate-exam-wise-marksheet?id=$id&exam_id=$examids';

                        print(id);
                        print(examids);
                        print(url);
                        // Estu.navigateTo(context, DownloadPdfPage());
                        try {
                          // Open the URL in Chrome (or default browser)
                          if (await canLaunch(url)) {
                            await launch(url);
                          } else {
                            print('Could not launch $url');
                          }
                        } catch (e) {
                          print('Error occurred: $e');
                        }
                      },
                      child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: tWhite,
                              boxShadow: [tBoxShadow]),
                          margin: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          padding:
                              EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                          child: Row(
                            children: [
                              Image.asset(
                  Images.PDFIMAGE,
                  scale: 4,
                ),
                              
                              // Image.asset(
                              //   PDFIMAGE,
                              //   scale: 3.5,
                              // ),
                              SizedBox(
                                width: 1.w,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Marks Sheet",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 10.sp : 14.sp),
                                    ),
                                    // Row(
                                    //   children: [
                                    //     Text("Marksheet.pdf-"),
                                    //     Text("867 Kb"),
                                    //   ],
                                    // ),
                                  ],
                                ),
                              ),
                              Image.asset(
                                'assets/images/tabler_download.png',
                                scale: 3.5,
                                color: tPrimaryColor,
                              ),
                              SizedBox(
                                width: 2.w,
                              )
                            ],
                          )),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                          child: CustomTable(parentexamTable: parentexamTable)),
                    ),
                  ],
                ),
    );
  }
}

class CustomTable extends StatelessWidget {
  final Map<String, List<dynamic>> parentexamTable;
  CustomTable({required this.parentexamTable});

  Color _gradeColor(String grade) {
    switch (grade.toUpperCase()) {
      case 'A+':
      case 'A':
        return Color(0xFF2E7D32);
      case 'B':
      case 'B+':
        return Color(0xFF1565C0);
      case 'C':
        return Color(0xFFF57F17);
      case 'D':
        return Color(0xFFE65100);
      default:
        return Color(0xFFC62828);
    }
  }

  @override
  Widget build(BuildContext context) {
    List data = parentexamTable['data'] ?? [];

    if (data.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('No exam marks found',
              style: TextStyle(color: Colors.grey, fontSize: 14)),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text(
              'Subject-wise Results',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: tPrimaryColor,
                fontSize: isTab(context) ? 10.sp : 14,
              ),
            ),
          ),
          ...data.map<Widget>((row) {
            final subject    = row['Subject']?.toString() ?? '';
            final total      = row['Total Marks']?.toString() ?? '0';
            final scored     = row['Marks Scored']?.toString() ?? '0';
            final percentage = row['Percentage']?.toString() ?? '0%';
            final grade      = row['Grade']?.toString() ?? 'N/A';

            double progress = 0;
            try {
              final s = double.tryParse(scored) ?? 0;
              final t = double.tryParse(total) ?? 1;
              progress = t > 0 ? (s / t).clamp(0.0, 1.0) : 0;
            } catch (_) {}

            return Container(
              margin: EdgeInsets.only(bottom: 12),
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          subject,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: isTab(context) ? 9.sp : 13,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _gradeColor(grade).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: _gradeColor(grade), width: 1.5),
                        ),
                        child: Text(
                          grade,
                          style: TextStyle(
                            color: _gradeColor(grade),
                            fontWeight: FontWeight.w800,
                            fontSize: isTab(context) ? 9.sp : 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(tPrimaryColor),
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$scored / $total',
                        style: TextStyle(
                          color: tPrimaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: isTab(context) ? 8.sp : 12,
                        ),
                      ),
                      Text(
                        percentage,
                        style: TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.w600,
                          fontSize: isTab(context) ? 8.sp : 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
