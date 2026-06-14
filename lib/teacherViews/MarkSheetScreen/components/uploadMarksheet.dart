import 'dart:math';

import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import '../../../../globalWidgets/button.dart';
import '../../../api_services/userApi.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../providers/parentProvider.dart';
import '../../../responsive.dart';
import '../../upload_marksheet/stdentdetailslist/studentDetailspage.dart';
import 'upload_marksheet_textfild.dart';

class MarksheetUploadbottomsheet extends StatefulWidget {
  var data;
  var subjectID;
  var loadData;
  var subjectname;
  MarksheetUploadbottomsheet(
      {this.data, this.loadData, this.subjectID, this.subjectname});

  @override
  State<MarksheetUploadbottomsheet> createState() =>
      _MarksheetUploadbottomsheetState();
}

class _MarksheetUploadbottomsheetState
    extends State<MarksheetUploadbottomsheet> {
  final TextEditingController _totalcontroller = TextEditingController();
  List<TextEditingController> controllers = [];
  List<String> userInputs = [];
  int itemCount = 100;
//
  String? uploadedImageUrl;
  bool isUploaded = false;

  //
  var updatemarkresponce;
  @override
  void initState() {
    getMarksDivisionData();
    super.initState();
    controllers = List.generate(itemCount, (_) => TextEditingController());
    userInputs = List.generate(itemCount, (_) => '');
  }

  var endImg;
  bool isImageUploading = false;

  var examData;

  var examNOK;
  var errorMessage;
  var marksDivision = [];
  var dataNOK;
  bool isLoading = true;
  bool isLoadingone = true;
  var marksResponse;

  getMarksDivisionData() async {
    setState(() {
      isLoading = true;
    });
    print('dataaaa>>>>>>>>>>>>>>>>>${widget.data}');
    print(widget.data);
    var res = await UserAPI().getMarksDivisionApi(
        context,
        widget.data['exam_scheduled_id'].toString(),
        // widget.subjectID.toString(),
        widget.data['student']['id'].toString(),
        widget.data['exams_result_id'].toString());
    print('message' + res.toString());

    if (res != null && res['status'] == 'OK') {
      setState(() {
        marksDivision = res['marksDevisions'] ?? [];
        marksResponse = res;
        isLoading = false;
      });
      print('marksDivision>>>>>>>>>>>>>>>$marksDivision');
    } else {
      setState(() {
        dataNOK = res != null ? res["status"] : 'Error';
        marksDivision = [];
        isLoading = false;
      });
    }
  }

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // Dispose of all controllers when the widget is removed from the widget tree
    for (var controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  // String getGrade(int totalMarks) {
  //   if (totalMarks >= 90 && totalMarks <= 100) {
  //     return 'A';
  //   } else if (totalMarks >= 75 && totalMarks < 90) {
  //     return 'B';
  //   } else if (totalMarks >= 50 && totalMarks < 75) {
  //     return 'C';
  //   } else if (totalMarks >= 35 && totalMarks < 50) {
  //     return 'D';
  //   } else {
  //     return 'Fail';
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ParentProvider>(context, listen: false);
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.data['student'] == null
                      ? ""
                      : widget.data['student']['student_name'],
                  style: GoogleFonts.nunito(
                      color: Colors.green,
                      fontSize:isTab(context)?14.sp: 16.sp,
                      fontWeight: FontWeight.w700),
                ),
                GestureDetector(
                  onTap: () {
                    // final provider =
                    //     Provider.of<PartnerProvider>(context, listen: false);
                    // provider.storeMarsheetImage(null);
                    // widget.loadData();
                    Estu.navigateBack(context);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                    decoration: BoxDecoration(
                        boxShadow: [tBoxShadow],
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10)),
                    child: Icon(
                      Icons.close,
                      color: Colors.black,
                      size: 25.0,
                    ),
                  ),
                )
              ],
            ),
            Row(
              children: [
                Text(
                  "Upload",
                  style: GoogleFonts.nunito(
                      color: Colors.black,
                      fontSize:isTab(context)?10.sp:  12.sp,
                      fontWeight: FontWeight.w700),
                ),
                SizedBox(
                  width: 1.w,
                ),
                Text(
                  widget.data['student'] == null
                      ? ""
                      : widget.data['student']['student_name'],
                  style: GoogleFonts.nunito(
                      color: Colors.green,
                     fontSize:isTab(context)?10.sp:  12.sp,
                      fontWeight: FontWeight.w700),
                ),
                SizedBox(
                  width: 1.w,
                ),
                Text(
                  "Marks",
                  style: GoogleFonts.nunito(
                      color: Colors.black,
           fontSize:isTab(context)?10.sp:  12.sp,
                      fontWeight: FontWeight.w700),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
              decoration: BoxDecoration(
                  color: tgreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10)),
              height: 0.3.h,
              width: double.infinity,
            ),
            Container(
              decoration: BoxDecoration(
                color: Color.fromRGBO(36, 132, 58, 0.04),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
              child: isLoading
                  ? Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                vertical: 8.0,
                              ),
                              width: 30.w,
                              height: 3.h,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                          ),
                          ListView.builder(
                            itemCount: 4,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              return Row(
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Container(
                                      margin: EdgeInsets.symmetric(
                                        vertical: 8.0,
                                      ),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 20),
                                      // width: 10.w,
                                      height: 6.h,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 2.w),
                                  Expanded(
                                    flex: 6,
                                    child: Container(
                                      margin: EdgeInsets.symmetric(
                                        vertical: 8.0,
                                      ),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 20),
                                      // width: 10.w,
                                      height: 6.h,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    )
                  : marksDivision.isEmpty
                      ? Center(
                          child: Lottie.asset(
                            Images.NO_DATA_LOTTIE,
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.subjectname,
                              style: GoogleFonts.nunito(
                                  color: Colors.green,
                 fontSize:isTab(context)?10.sp:  16.sp,
                                  fontWeight: FontWeight.w700),
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            ListView.builder(
                              itemCount: marksDivision.length ?? 0,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (BuildContext context, int index) {
                                var marksDivisionData = marksDivision[index];
                                // final controller = controllers[index];

                                return Column(
                                  children: [
                                    // Text( marksDivisionData[
                                    //                         'id']
                                    //                     .toString(),),
                                    // Text( marksDivisionData[
                                    //                         'exam_schedule_id']
                                    //                     .toString(),),
                                    // Text( marksDivisionData[
                                    //                         'student_id']
                                    //                     .toString(),),

                                    Container(
                                      margin:
                                          EdgeInsets.symmetric(vertical: 0.5.h),
                                      child: 
                                      
                                      CustomTextFieldWidget(
                                        // controller: textController,
                                      validator: (value) {
  if (value == null || value.isEmpty) {
    return 'Please enter a value';
  }

  // Check if the entered value is a valid number (int or double)
  double? doubleValue = double.tryParse(value);
  
  if (doubleValue == null) {
    return 'Please enter a valid number';
  }
  
  // Check if the value is negative
  if (doubleValue < 0) {
    return 'Marks cannot be negative';
  }
  
  var maxMarks = marksDivisionData['max_marks'];
  
  // Convert maxMarks to double if it's an int
  double maxMarksDouble = maxMarks is int ? maxMarks.toDouble() : maxMarks;
  
  if (doubleValue > maxMarksDouble) {
    return 'Marks cannot exceed $maxMarks';
  }
  
  return null;
},
                                        labeltext: marksDivisionData[
                                                    'short_hand'] !=
                                                ''
                                            ? marksDivisionData['short_hand']
                                            : marksDivisionData[
                                                'marks_devision_name'],
                                        hintText: "",
                                 
                                        label: "",
                                        initialValue:
                                            marksDivisionData['marks_scored']
                                                    .toString() ??
                                                '',
                                        isValid: true,

                                        readOnly: false,
                                   
                                        // controller: controllers[index],
                                        keyboardType: TextInputType.number,
 onChanged: (value) async {
  try {
    var updatedValue = value.isNotEmpty
        ? value
        : marksDivisionData['marks_scored'].toString();
    
    setState(() {
      userInputs[index] = updatedValue; // Store user input for this field
    });
    
    // Make the API call
    var res = await UserAPI().getUpdateMarksApi(
        context,
        marksDivisionData['id'].toString(),
        marksDivisionData['exam_schedule_id'].toString(),
        marksDivisionData['student_id'].toString(),
        updatedValue.toString());

    print('message: ' + res.toString());

    // Handle the response
    if (res['status'] == 'OK') {
      setState(() {
        print('Input for Item $index: $value');
        updatemarkresponce = res;

        print('UPDATE marks>>>>>>>>>>>>>>>>> $updatemarkresponce.');

        print(updatemarkresponce['totalMarks']);
        print(updatemarkresponce['grade']);
      });
    } else {
      setState(() {
        dataNOK = res["status"];
      });
    }
  } catch (error) {
    // Handle any errors
    setState(() {});
    print("Error: $error");
  }
},
                                
                                      ),
                                    ),
                               
                               
                                  ],
                                );
                              },
                            ),
                    
                            Row(
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 20),
                                    decoration: BoxDecoration(
                                      color: Color.fromRGBO(36, 132, 58, 1)
                                          .withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Total',
                                        style: GoogleFonts.nunito(
                                          color: Colors.black,
                                          fontSize:isTab(context)?10.sp:  14.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                         
                                SizedBox(width: 2.w),
                              Expanded(
  flex: 6,
  child: Container(
    padding: EdgeInsets.symmetric(
        vertical: 12, horizontal: 20),
    decoration: BoxDecoration(
      color: Color(0xFF757575).withOpacity(0.1),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      () {
        var totalMarks = (updatemarkresponce != null &&
                updatemarkresponce['totalMarks'] != null)
            ? updatemarkresponce['totalMarks']
            : marksResponse['totalMarks'];
        
        double marksValue = totalMarks is double 
            ? totalMarks 
            : double.parse(totalMarks.toString());
        
        // Format to show appropriate decimal places
        if (marksValue == marksValue.toInt()) {
          // If it's a whole number, show without decimals
          return marksValue.toInt().toString();
        } else {
          // If it has decimals, show up to 2 decimal places, removing trailing zeros
          String formatted = marksValue.toStringAsFixed(2);
          formatted = formatted.replaceAll(RegExp(r'0*$'), '');
          formatted = formatted.replaceAll(RegExp(r'\.$'), '');
          return formatted;
        }
      }(),
      style: GoogleFonts.nunito(
        color: Colors.black,
        fontSize: isTab(context) ? 10.sp : 14.sp,
        fontWeight: FontWeight.w700,
      ),
    ),
  ),
),
                              ],
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 20),
                                    decoration: BoxDecoration(
                                      color: tgreen.withOpacity(0.5),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Grade',
                                        style: GoogleFonts.nunito(
                                          color: Colors.black,
                                           fontSize:isTab(context)?10.sp:  14.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 2.w),
                           Expanded(
  flex: 6,
  child: Container(
    padding: EdgeInsets.symmetric(
        vertical: 12, horizontal: 20),
    decoration: BoxDecoration(
      color: tgreen.withOpacity(0.5),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      () {
        var grade = (updatemarkresponce != null &&
                updatemarkresponce['grade'] != null)
            ? updatemarkresponce['grade']
            : marksResponse['grade'];
        
        // Handle null or empty grade
        if (grade == null || grade.toString().trim().isEmpty) {
          return 'N/A';
        }
        
        // If grade is a number (like GPA), format it to 2 decimal places
        if (grade is num) {
          double gradeValue = grade.toDouble();
          if (gradeValue == gradeValue.toInt()) {
            return gradeValue.toInt().toString();
          } else {
            String formatted = gradeValue.toStringAsFixed(2);
            formatted = formatted.replaceAll(RegExp(r'0*$'), '');
            formatted = formatted.replaceAll(RegExp(r'\.$'), '');
            return formatted;
          }
        }
        
        // For string grades (A, B, C, etc.), return as is
        return grade.toString().trim();
      }(),
      style: GoogleFonts.nunito(
        color: Colors.black,
        fontSize: isTab(context) ? 10.sp : 14.sp,
        fontWeight: FontWeight.w700,
      ),
    ),
  ),
),
                              ],
                            ),
                            SizedBox(
                              height: 1.h,
                            ),
                          
                            SizedBox(
                              height: 3.h,
                            ),
                           Align(
  alignment: Alignment.bottomCenter,
  child: Button(
      borderSide: BorderSide(color: tgreen),
      color: tgreen,
      width: 50.w,
      height: 6.5.h,
      textcolor: Colors.white,
      bottonText: 'Submit',
      onTap: (startLoading, stopLoading, btnState) async {
        startLoading(); // Start the loading state
        print("Starting submit process...");
        print(updatemarkresponce);
        print(provider.getMarksGrade);
        var submitresult;
        
        if (_formKey.currentState!.validate()) {
          try {
            // Make the API call
            var res = await UserAPI().getUpdateTotalMarksApi(
                context,
                marksDivision[0]['exam_result_id'].toString(),
                updatemarkresponce != null && updatemarkresponce['grade'] != null
                    ? updatemarkresponce['grade'].toString()
                    : marksResponse != null && marksResponse['grade'] != null
                        ? marksResponse['grade'].toString()
                        : '');

            print('API Response: ' + res.toString());

            // Handle the response
            if (res['status'] == 'OK') {
              setState(() {
                submitresult = res['updatemarkresponce'] ?? 0;
                print('Submit marks result: $submitresult');
              });
              
              // Call the provided function to reload data
              widget.loadData();
              
              // Stop loading and close the bottom sheet
              stopLoading();
              Navigator.pop(context);
              
            } else {
              setState(() {
                dataNOK = res["status"];
              });
              stopLoading(); // Stop loading on error
              
              // Show error message to user
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Failed to submit marks: ${res["message"] ?? "Unknown error"}'),
                  backgroundColor: Colors.red,
                ),
              );
            }
          } catch (error) {
            // Handle any errors
            stopLoading(); // Stop loading on error
            print("Error: $error");
            
            // Show error message to user
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('An error occurred: $error'),
                backgroundColor: Colors.red,
              ),
            );
          }
        } else {
          stopLoading(); // Stop loading if validation fails
        }
      }),
),
                            SizedBox(
                              height: 0.5.h,
                            ),
                          ],
                        ),
            ),
          ],
        ),
      ),
    );
  }

// Method to show the error dialog
  void _showErrorDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: tWhite,
          title: Text('Invalid Input'),
          content: Text('Total marks should not exceed 100.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
