import 'dart:io';

import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/HomeScreenApis.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/statusConstants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/components/marks_type_screen.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/components/total_student_screens.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/student_details.dart';
// import 'package:advance_pdf_viewer2/advance_pdf_viewer.dart';
import 'package:cached_network_image/cached_network_image.dart';
// import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_web_browser/flutter_web_browser.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../globalWidgets/button.dart';
import '../../../responsive.dart';

class StudentCard extends StatefulWidget {
  StudentCard({
    Key? key,
    required this.showButton,
    this.studentDetail,
    this.name,
    this.className,
    this.examName,
    this.markType,
  }) : super(key: key);
  final bool showButton;
  final studentDetail;
  final name;
  final className;
  final examName;
  final markType;

  @override
  State<StudentCard> createState() => _StudentCardState();
}

class _StudentCardState extends State<StudentCard> {
  List<String> texts = ['550', '600', '91.6%'];

  late int selectedRadio = 1;

  void setSelectedRadio(int val) {
    // This method sets the selected radio value.
    // You can add code here to handle the selected radio value.
    // For example, you can update a variable or perform some other action.
    // In this example, I'm just printing the selected value.
    print('Selected radio value: $val');
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Estu.navigateTo(
            context,
            StudentDetails(
              studentDetails: widget.studentDetail,
            ));
      },
      child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: isTab(context) ? 3.w : 3.w,
              vertical: isTab(context) ? 2.h : 2.h),
          decoration: BoxDecoration(
            color: tWhite,
            boxShadow: [tBoxShadow],
            borderRadius: BorderRadius.circular(10.0),
            border: Border.all(color: Colors.white),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  // Image.asset(
                  //   Images.PROFILE1,
                  //   scale: isTab(context) ? 3 : 4,
                  // ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      width: isTab(context) ? 250 : 15.w,
                      height: isTab(context) ? 250 : 8.h,
                      child: CachedNetworkImage(
                        imageUrl: widget.studentDetail['profile_photo'],
                        fit: BoxFit.fill,
                        progressIndicatorBuilder:
                            (context, url, downloadProgress) =>
                                SpinKitThreeBounce(
                          size: 10,
                          color: tSecondaryColor,
                        ),
                        errorWidget: (context, url, error) =>
                            Icon(Icons.person, size: 5.h),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: isTab(context) ? 2.w : 2.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      widget.name == null
                          ? Text(
                              widget.studentDetail['student_name'],
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          : Text(
                              widget.name,
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                      SizedBox(
                        height: isTab(context) ? 0.5.h : 0.5.h,
                      ),
                      Text(
                        "Roll no : " +
                            widget.studentDetail['rool_number'].toString(),
                        style: TextStyle(
                          fontSize: isTab(context) ? 10.sp : 12.sp,
                          color: tGray,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (widget.showButton)
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) {
                          return Container(
                            height: MediaQuery.of(context).size.height / 2,
                            child: UploadDocument(
                                studentDetail: widget.studentDetail,
                                showButton: widget.showButton,
                                examName: widget.examName,
                                markType: widget.markType,
                                className: widget.className),
                          );
                        });
                  },
                  child: Container(
                    height: isTab(context) ? 5.h : 5.h,
                    width: isTab(context) ? 25.w : 25.w,
                    decoration: BoxDecoration(
                        color: tPrimaryColor,
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          Images.UPLOAD,
                          scale: isTab(context) ? 3 : 3.5,
                        ),
                        SizedBox(
                          width: isTab(context) ? 1.w : 1.w,
                        ),
                        Text(
                          widget.studentDetail['exams_result'] == ''
                              ? "Upload"
                              : "Re -upload",
                          style: GoogleFonts.nunito(
                            color: tWhite,
                            fontSize: isTab(context) ? 10.sp : 10.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              // Button(
              //   //borderRadius: BorderRadius.circular(10),
              //   bottonText: "Upload",
              //   borderSide: BorderSide(
              //     color: tPrimaryColor,
              //   ),
              //   onTap: (startLoading, stopLoading, btnState) async {
              //     // _showMyDialog(context);
              //   },
              //   color: tPrimaryColor,
              //   textcolor: tWhite,
              //   fontWeight: FontWeight.w500,
              //   height: 5.h,
              //   width: 25.w,
              // ),
            ],
          )),
    );
  }
}

class UploadDocument extends StatefulWidget {
  const UploadDocument(
      {Key? key,
      this.studentDetail,
      this.showButton,
      this.examName,
      this.markType,
      this.className})
      : super(key: key);
  final studentDetail;
  final showButton;
  final examName;
  final markType;
  final className;

  @override
  State<UploadDocument> createState() => _UploadDocumentState();
}

class _UploadDocumentState extends State<UploadDocument> {
  bool isurlLoading = false;
  var marksheetPDF;
  var fileName;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  TextEditingController _gpaController = TextEditingController();
  var isEdit = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Form(
        key: _formKey,
        child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.0),
                topRight: Radius.circular(10.0),
              ),
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.studentDetail['student_name'].toString(),
                          style: TextStyle(
                            color: Color(0xFF24843A),
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Estu.navigateBack(context);
                          },
                          child: Image.asset(
                            "assets/images/cross_mark.png",
                            scale: 4,
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Upload',
                          style: TextStyle(
                            color: tBlack,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(
                          width: 0.5.h,
                        ),
                        Text(
                          widget.examName.toString(),
                          style: TextStyle(
                            color: tgreen,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                            height: 0,
                          ),
                        ),
                        SizedBox(
                          width: 0.5.h,
                        ),
                        Text(
                          'Marksheet',
                          style: TextStyle(
                            color: tBlack,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                            height: 0,
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 1.5.h,
                    ),
                    Container(
                      width: 50.w,
                      height: 0.1.h,
                      color: tGray,
                    ),
                    SizedBox(
                      height: 2.5.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Marks total',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            height: 0,
                          ),
                        ),
                        SizedBox(
                          height: 1.h,
                        ),
                        // Container(
                        //   height: 6.h,
                        //   child: ListView.builder(
                        //     itemCount: 3,
                        //     scrollDirection: Axis.horizontal,
                        //     itemBuilder:
                        //         (BuildContext context, int index) {
                        //       return Padding(
                        //         padding: const EdgeInsets.all(3.0),
                        //         child: Container(
                        //           width: 28.w,
                        //           height: 6.h,
                        //           decoration: ShapeDecoration(
                        //             color: Color.fromARGB(
                        //                 255, 191, 220, 198),
                        //             shape: RoundedRectangleBorder(
                        //               borderRadius:
                        //                   BorderRadius.circular(12),
                        //             ),
                        //           ),
                        //           child: Center(
                        //             child: Text(
                        //               texts[index],
                        //               style: TextStyle(
                        //                 color: tBlack,
                        //                 fontWeight: FontWeight.w600,
                        //                 fontSize: 13.sp,
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //       );
                        //     },
                        //   ),
                        // ),
                        widget.studentDetail['exams_result'] == ''
                            ? TextFormField(
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700), // Text color
                                controller: _gpaController,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Please enter the CGPA";
                                  } else {
                                    return null;
                                  }
                                },
                                inputFormatters: <TextInputFormatter>[
                                  widget.markType == marks_type_percentage
                                      ? FilteringTextInputFormatter.digitsOnly
                                      : FilteringTextInputFormatter.allow(
                                          RegExp(r'^\d+\.?\d{0,2}')),
                                  widget.markType == marks_type_percentage
                                      ? LengthLimitingTextInputFormatter(3)
                                      : LengthLimitingTextInputFormatter(5),
                                ],
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor:
                                      Color(0xFF24843A).withOpacity(0.10),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(12),
                                  ),

                                  suffixIcon: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Text(
                                      widget.markType == marks_type_percentage
                                          ? 'In %'
                                          : 'In CGPA',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Color(0xFFAAAAAA),
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w600,
                                        height: 0,
                                      ),
                                    ),
                                  ),
                                  hintText: 'Enter here',
                                  hintStyle: TextStyle(
                                      color:
                                          Color(0xFFAAAAAA)), // Hint text color
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 16), // Padding
                                ),
                              )
                            : TextFormField(
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700), // Text color
                                // controller: _gpaController
                                // ..text = widget.studentDetail['exams_result']
                                //         ['percentage_or_gpa']
                                //       .toString(),
                                readOnly: isEdit == true ? false : true,
                                controller: _gpaController
                                  ..text = widget.studentDetail['exams_result']
                                              ['percentage_or_gpa'] !=
                                          null
                                      ? widget.studentDetail['exams_result']
                                              ['percentage_or_gpa']
                                          .toString()
                                      : ''
                                  ..selection = TextSelection.fromPosition(
                                      TextPosition(
                                          offset:
                                              _gpaController.text.length - 0)),
                                onChanged: (txt) {
                                  widget.studentDetail['exams_result']
                                      ['percentage_or_gpa'] = txt;
                                  _gpaController.value = TextEditingValue(
                                      text: txt,
                                      selection: TextSelection.collapsed(
                                        offset:
                                            widget.studentDetail['exams_result']
                                                ['percentage_or_gpa'],
                                      ));
                                },
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Please enter the CGPA";
                                  } else {
                                    return null;
                                  }
                                },
                                inputFormatters: <TextInputFormatter>[
                                  widget.markType == marks_type_percentage
                                      ? FilteringTextInputFormatter.digitsOnly
                                      : FilteringTextInputFormatter.allow(
                                          RegExp(r'^\d+\.?\d{0,2}')),
                                  widget.markType == marks_type_percentage
                                      ? LengthLimitingTextInputFormatter(3)
                                      : LengthLimitingTextInputFormatter(5),
                                  widget.markType == marks_type_percentage
                                      ? LengthLimitingTextInputFormatter(3)
                                      : LengthLimitingTextInputFormatter(5),
                                ],
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor:
                                      Color(0xFF24843A).withOpacity(0.10),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(12),
                                  ),

                                  suffixIcon: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Text(
                                      widget.markType == marks_type_percentage
                                          ? 'In %'
                                          : 'In CGPA',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Color(0xFFAAAAAA),
                                        fontSize: 11.sp,
                                        fontWeight: FontWeight.w600,
                                        height: 0,
                                      ),
                                    ),
                                  ),
                                  hintText: 'Enter here',
                                  hintStyle: TextStyle(
                                      color:
                                          Color(0xFFAAAAAA)), // Hint text color
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 16), // Padding
                                ),
                              ),

                        SizedBox(
                          height: 3.h,
                        ),
                        widget.studentDetail['exams_result'] == ''
                            ?    GestureDetector(
                                    onTap: () async {
                                      setState(() {
                                        isurlLoading = true;
                                      });
                                      FilePickerResult? result =
                                          await FilePicker.platform.pickFiles(
                                        type: FileType.custom,
                                        allowedExtensions: ['pdf'],
                                      );
                                      print("result");
                                      if (result != null) {
                                        PlatformFile file = result.files.first;
                                        print("File Path: ${file.path}");
                                        List<String> parts =
                                            file.path!.split('/');
                                        setState(() {
                                          fileName = parts.last;
                                        });
                                        print(fileName);
                                        File _file = File(file.path.toString());
                                        FirebaseStorage storage =
                                            FirebaseStorage.instance;
                                        Reference ref = storage.ref().child(
                                            file.path.toString() +
                                                DateTime.now().toString());
                                        UploadTask uploadTask =
                                            ref.putFile(_file);
                                        print(uploadTask);
                                        uploadTask.then((res) async {
                                          var url =
                                              await res.ref.getDownloadURL();
                                          print(url);
                                          setState(() {
                                            marksheetPDF = url;
                                          });
                                          /////////////;
                                        });

                                        print(marksheetPDF.toString());

                                        setState(() {
                                          isurlLoading = false;
                                        });
                                      } else {
                                        print('Failed');
                                        // User canceled the picker
                                      }
                                      print("result");
                                    },
                                    child: Container(
                                      width: 85.w,
                                      height: 15.h,
                                      // margin: EdgeInsets.symmetric(horizontal: 15),
                                      child: isurlLoading == true
                                          ? Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            )
                                          : marksheetPDF != null
                                              ? ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: Center(
                                                      child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          Icon(
                                                            Icons
                                                                .file_copy_outlined,
                                                            color: tred,
                                                          ),
                                                          Text(
                                                            'Marks PDF',
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                                color: tBlack,
                                                                fontSize:
                                                                    14.sp),
                                                          ),
                                                        ],
                                                      ),
                                                      Text(
                                                        'Marksheet Uploaded successfully',
                                                        style: TextStyle(
                                                          color: tgreen,
                                                          fontSize: 10.sp,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: 1.h,
                                                      ),
                                                    ],
                                                  )),
                                                )
                                              : Column(
                                                  children: [
                                                    SizedBox(height: 3.h),
                                                    Icon(Icons.upload_file,
                                                        size: 30),
                                                    SizedBox(height: 1.5.h),
                                                    Text('Add document',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          color: tBlack,
                                                          fontSize: 10.sp,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          height: 1.35,
                                                          letterSpacing: 0.30,
                                                        )),
                                                    SizedBox(height: 1.h),
                                                    Text('Browse files',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          color: tblue,
                                                          fontSize: 11.sp,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          height: 1.35,
                                                          letterSpacing: 0.30,
                                                        )),
                                                  ],
                                                ),
                                    ),
                               
                                 
                              )
                            : isEdit == true
                                ?   GestureDetector(
                                        onTap: () async {
                                          setState(() {
                                            isurlLoading = true;
                                          });
                                          FilePickerResult? result =
                                              await FilePicker.platform
                                                  .pickFiles(
                                            type: FileType.custom,
                                            allowedExtensions: ['pdf'],
                                          );
                                          print("result");
                                          if (result != null) {
                                            PlatformFile file =
                                                result.files.first;
                                            print("File Path: ${file.path}");
                                            List<String> parts =
                                                file.path!.split('/');
                                            setState(() {
                                              fileName = parts.last;
                                            });
                                            print(fileName);
                                            File _file =
                                                File(file.path.toString());
                                            FirebaseStorage storage =
                                                FirebaseStorage.instance;
                                            Reference ref = storage.ref().child(
                                                file.path.toString() +
                                                    DateTime.now().toString());
                                            UploadTask uploadTask =
                                                ref.putFile(_file);
                                            print(uploadTask);
                                            uploadTask.then((res) async {
                                              var url = await res.ref
                                                  .getDownloadURL();
                                              print(url);
                                              setState(() {
                                                marksheetPDF = url;
                                              });
                                              /////////////;
                                            });
                                            print(
                                                'dddddddddddddddddddddddddddddddddddddddddddddddddddddd');
                                            print(marksheetPDF.toString());
                                            setState(() {
                                              isurlLoading = false;
                                            });
                                          } else {
                                            print('Failed');
                                            // User canceled the picker
                                          }
                                          print("result");
                                        },
                                        child: Container(
                                          width: 85.w,
                                          height: 15.h,
                                          // margin: EdgeInsets.symmetric(horizontal: 15),
                                          child: isurlLoading == true
                                              ? Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                )
                                              : marksheetPDF != null
                                                  ? ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                      child: Center(
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Icon(
                                                                  Icons
                                                                      .file_copy_outlined,
                                                                  color: tred,
                                                                ),
                                                                Text(
                                                                  'Marks PDF',
                                                                  style: TextStyle(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w700,
                                                                      color:
                                                                          tBlack,
                                                                      fontSize:
                                                                          14.sp),
                                                                ),
                                                              ],
                                                            ),
                                                            Text(
                                                              'Marksheet Uploaded successfully',
                                                              style: TextStyle(
                                                                color: tgreen,
                                                                fontSize: 10.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 1.h,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    )
                                                  : Column(
                                                      children: [
                                                        SizedBox(height: 3.h),
                                                        Icon(Icons.upload_file,
                                                            size: 30),
                                                        SizedBox(height: 1.5.h),
                                                        Text('Add document',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                              color: tBlack,
                                                              fontSize: 10.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              height: 1.35,
                                                              letterSpacing:
                                                                  0.30,
                                                            )),
                                                        SizedBox(height: 1.h),
                                                        Text('Browse files',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                              color: tblue,
                                                              fontSize: 11.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              height: 1.35,
                                                              letterSpacing:
                                                                  0.30,
                                                            )),
                                                      ],
                                                    ),
                                        ),
                                      
                                  )
                                : Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 22),
                                    child:  GestureDetector(
                                        onTap: () async {},
                                        child: Container(
                                            width: 85.w,
                                            height: 15.h,
                                            // margin: EdgeInsets.symmetric(horizontal: 15),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: Center(
                                                  child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Stack(
                                                        children: [
                                                          Image.asset(
                                                            "assets/images/pdf_image.png",
                                                            scale: 3.5,
                                                          ),
                                                          Positioned(
                                                            top: 0,
                                                            bottom: 3,
                                                            right: 47,
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    print(
                                                                        "pdf");
                                                                    // Estu.navigateTo(
                                                                    //     context,
                                                                    //     PdfViewScreen(
                                                                    //       url: widget
                                                                    //           .studentDetail['exams_result']['marks_sheet']
                                                                    //           .toString(),
                                                                    //     ));
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            12,
                                                                        vertical:
                                                                            5),
                                                                    decoration:
                                                                        ShapeDecoration(
                                                                      color:
                                                                          tWhite,
                                                                      shape: RoundedRectangleBorder(
                                                                          side: BorderSide(
                                                                              color:
                                                                                  tPrimaryColor),
                                                                          borderRadius:
                                                                              BorderRadius.circular(6)),
                                                                    ),
                                                                    child: Row(
                                                                      children: [
                                                                        Icon(
                                                                          Icons
                                                                              .remove_red_eye,
                                                                          color:
                                                                              tPrimaryColor,
                                                                          size:
                                                                              20,
                                                                        ),
                                                                        SizedBox(
                                                                          width:
                                                                              1.w,
                                                                        ),
                                                                        Text(
                                                                          'View',
                                                                          style:
                                                                              TextStyle(
                                                                            color:
                                                                                tPrimaryColor,
                                                                            fontSize:
                                                                                14,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            height:
                                                                                0,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                                SizedBox(
                                                                  width: 2.h,
                                                                ),
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    _openInAppBrowser(widget
                                                                        .studentDetail[
                                                                            'exams_result']
                                                                            [
                                                                            'marks_sheet']
                                                                        .toString());
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            12,
                                                                        vertical:
                                                                            5),
                                                                    decoration:
                                                                        ShapeDecoration(
                                                                      color:
                                                                          tWhite,
                                                                      shape: RoundedRectangleBorder(
                                                                          side: BorderSide(
                                                                              color:
                                                                                  tPrimaryColor),
                                                                          borderRadius:
                                                                              BorderRadius.circular(6)),
                                                                    ),
                                                                    child: Row(
                                                                      children: [
                                                                        Icon(
                                                                          Icons
                                                                              .download,
                                                                          size:
                                                                              20,
                                                                          color:
                                                                              tPrimaryColor,
                                                                        ),
                                                                        SizedBox(
                                                                          width:
                                                                              1.w,
                                                                        ),
                                                                        Text(
                                                                          'Download',
                                                                          style:
                                                                              TextStyle(
                                                                            color:
                                                                                tPrimaryColor,
                                                                            fontSize:
                                                                                14,
                                                                            fontWeight:
                                                                                FontWeight.w600,
                                                                            height:
                                                                                0,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      // Icon(
                                                      //   Icons.file_copy_outlined,
                                                      //   color: tred,
                                                      // ),

                                                      // Text(
                                                      //   // getFileNameFromUrl(
                                                      //   //   widget.studentDetail[
                                                      //   //           'exams_result']
                                                      //   //           ['marks_sheet']
                                                      //   //       .toString(),
                                                      //   // ).toString(),
                                                      //   'PDF file',
                                                      //   style: TextStyle(
                                                      //       fontWeight: FontWeight.w700,
                                                      //       color: tBlack,
                                                      //       fontSize: 14.sp),
                                                      // ),
                                                    ],
                                                  ),
                                                ],
                                              )),
                                            )),
                                      ),
                                    ),
                                  
                        // widget.studentDetail['exams_result'] == ""
                        //     ? Container()
                        //     :

                        // : Row(
                        //     mainAxisAlignment:
                        //         MainAxisAlignment.spaceEvenly,
                        //     children: [
                        //       GestureDetector(
                        //         onTap: () {
                        //           Estu.navigateTo(
                        //               context,
                        //               PdfViewScreen(
                        //                 url: widget
                        //                     .studentDetail['exams_result']
                        //                         ['marks_sheet']
                        //                     .toString(),
                        //               ));
                        //         },
                        //         child: Container(
                        //           padding: EdgeInsets.symmetric(
                        //               horizontal: 12, vertical: 5),
                        //           decoration: ShapeDecoration(
                        //             color: tWhite,
                        //             shape: RoundedRectangleBorder(
                        //                 side: BorderSide(
                        //                     color: tPrimaryColor),
                        //                 borderRadius:
                        //                     BorderRadius.circular(6)),
                        //           ),
                        //           child: Row(
                        //             children: [
                        //               Icon(
                        //                 Icons.remove_red_eye,
                        //                 color: tPrimaryColor,
                        //                 size: 20,
                        //               ),
                        //               SizedBox(
                        //                 width: 0.5.w,
                        //               ),
                        //               Text(
                        //                 'View',
                        //                 style: TextStyle(
                        //                   color: tPrimaryColor,
                        //                   fontSize: 14,
                        //                   fontWeight: FontWeight.w600,
                        //                   height: 0,
                        //                 ),
                        //               ),
                        //             ],
                        //           ),
                        //         ),
                        //       ),
                        //       GestureDetector(
                        //         onTap: () {
                        //           _openInAppBrowser(widget
                        //               .studentDetail['exams_result']
                        //                   ['marks_sheet']
                        //               .toString());
                        //         },
                        //         child: Container(
                        //           padding: EdgeInsets.symmetric(
                        //               horizontal: 12, vertical: 5),
                        //           decoration: ShapeDecoration(
                        //             color: tWhite,
                        //             shape: RoundedRectangleBorder(
                        //                 side: BorderSide(
                        //                     color: tPrimaryColor),
                        //                 borderRadius:
                        //                     BorderRadius.circular(6)),
                        //           ),
                        //           child: Row(
                        //             children: [
                        //               Icon(
                        //                 Icons.download,
                        //                 size: 20,
                        //                 color: tPrimaryColor,
                        //               ),
                        //               SizedBox(
                        //                 width: 0.5.w,
                        //               ),
                        //               Text(
                        //                 'Download',
                        //                 style: TextStyle(
                        //                   color: tPrimaryColor,
                        //                   fontSize: 14,
                        //                   fontWeight: FontWeight.w600,
                        //                   height: 0,
                        //                 ),
                        //               ),
                        //             ],
                        //           ),
                        //         ),
                        //       )
                        //     ],
                        //   ),
                        SizedBox(
                          height: 3.h,
                        ),
                        widget.studentDetail['exams_result'] != ""
                            ? isEdit == true
                                ? Button(
                                    bottonText: "Re submit",
                                    borderSide: BorderSide(
                                      color: tPrimaryColor,
                                    ),
                                    onTap: (startLoading, stopLoading,
                                        btnState) async {
                                      // Estu.navigateBack(context);
                                      if (_formKey.currentState!.validate()) {
                                        if (marksheetPDF != null) {
                                          startLoading();
                                          // _openInAppBrowser(marksheetPDF.toString());
                                          // launch(marksheetPDF);
                                          // Estu.navigateTo(
                                          //     context,
                                          //     PdfViewScreen(
                                          //       url: marksheetPDF.toString(),
                                          //     ));

                                          SharedPreferences sharedPreferences =
                                              await SharedPreferences
                                                  .getInstance();
                                          var res = await HomeScreenAPI()
                                              .uploadMarksheetApi(
                                            context,
                                            sharedPreferences
                                                .getString('EXAM_ID')
                                                .toString(),
                                            widget.studentDetail['student_id']
                                                .toString(),
                                            _gpaController.text,
                                            marksheetPDF.toString(),
                                          );
                                          print(res);
                                          if (res['status'] == 'OK') {
                                            // stopLoading();
                                            Estu.forceNavigateTo(
                                                context,
                                                TotalStudents(
                                                  className: widget.className,
                                                  examName: widget.examName,
                                                  markType: widget.markType,
                                                ));
                                          } else {
                                            stopLoading();
                                            Estu.createAlert(context, 'Oops',
                                                res['error'].toString());
                                          }
                                          stopLoading();
                                        } else {
                                          stopLoading();
                                          Estu.createAlert(context, 'error',
                                              'Please upload marksheet');
                                        }
                                      }
                                    },
                                    color: tPrimaryColor,
                                    textcolor: tWhite,
                                    height: 6.h,
                                    width: 50.w,
                                  )
                                : Button(
                                    bottonText: "Edit mark-sheet",
                                    textcolor: tPrimaryColor,
                                    borderSide: BorderSide(
                                      width: 0.5.w,
                                      color: tPrimaryColor,
                                    ),
                                    onTap: (startLoading, stopLoading,
                                        btnState) async {
                                      startLoading();
                                      setState(() {
                                        isEdit = true;
                                      });
                                      stopLoading();
                                    })
                            : Button(
                                bottonText: "Submit",
                                borderSide: BorderSide(
                                  color: tPrimaryColor,
                                ),
                                onTap: (startLoading, stopLoading,
                                    btnState) async {
                                  // Estu.navigateBack(context);
                                  if (_formKey.currentState!.validate()) {
                                    if (marksheetPDF != null) {
                                      startLoading();
                                      // _openInAppBrowser(marksheetPDF.toString());
                                      // launch(marksheetPDF);
                                      // Estu.navigateTo(
                                      //     context,
                                      //     PdfViewScreen(
                                      //       url: marksheetPDF.toString(),
                                      //     ));

                                      SharedPreferences sharedPreferences =
                                          await SharedPreferences.getInstance();
                                      var res = await HomeScreenAPI()
                                          .uploadMarksheetApi(
                                        context,
                                        sharedPreferences
                                            .getString('EXAM_ID')
                                            .toString(),
                                        widget.studentDetail['student_id']
                                            .toString(),
                                        _gpaController.text,
                                        marksheetPDF.toString(),
                                      );
                                      print(res);
                                      if (res['status'] == 'OK') {
                                        // stopLoading();
                                        Estu.forceNavigateTo(
                                            context,
                                            TotalStudents(
                                              className: widget.className,
                                              examName: widget.examName,
                                              markType: widget.markType,
                                            ));
                                      } else {
                                        stopLoading();
                                        Estu.createAlert(context, 'Oops',
                                            res['error'].toString());
                                      }
                                      stopLoading();
                                    } else {
                                      stopLoading();
                                      Estu.createAlert(context, 'error',
                                          'Please upload marksheet');
                                    }
                                  }
                                },
                                color: tPrimaryColor,
                                textcolor: tWhite,
                                height: 6.h,
                                width: 50.w,
                              ),
                      ],
                    )
                  ],
                ),
              ),
            )),
      ),
    );
  }

  // void _openInAppBrowser(urld) async {
  //   await FlutterWebBrowser.openWebPage(
  //     url: urld,
  //   );
  // }
  void _openInAppBrowser(urld) async {
    await FlutterWebBrowser.openWebPage(
      url: urld,
    );
  }

  String getFileNameFromUrl(String url) {
    List<String> parts = url.split('%2F');
    String fileName = parts.last;
    return Uri.decodeComponent(fileName);
  }
}

// class PdfViewScreen extends StatefulWidget {
//   const PdfViewScreen({Key? key, this.url}) : super(key: key);
//   final url;

//   @override
//   State<PdfViewScreen> createState() => _PdfViewScreenState();
// }

// class _PdfViewScreenState extends State<PdfViewScreen> {
//   PDFDocument? document;
//   var url;
//   fetchDocument() async {
//     try {
//       document = await PDFDocument.fromURL(
//         widget.url,
//       );
//       setState(() {
//         url = document;
//       });
//     } catch (e) {
//       print("Error loading PDF: $e");
//     }
//   }

//   @override
//   void initState() {
//     fetchDocument();
//     // TODO: implement initState
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: url == null
//           ? Center(
//               child: CircularProgressIndicator(),
//             )
//           : Container(
//               child: PDFViewer(
//               document: url,
//             )),
//     );
//   }
// }
