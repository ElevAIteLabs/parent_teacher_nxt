import 'dart:developer';
import 'dart:io';
import 'package:NXT_School_managment_teacher_parent/views/leaveReports/leave_reports.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:intl/intl.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/global_textformfield_widegt.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

class RequestLeave extends StatefulWidget {
  const RequestLeave({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<RequestLeave> createState() => _RequestLeaveState();
}

class _RequestLeaveState extends State<RequestLeave> {
  TextEditingController _reasonController = TextEditingController();
  // TextEditingController _teacherController = TextEditingController();
  bool isUploadingFile = false;
  String pickedFilePath = "";
  bool isLoading = false;
  Future<void> pickDoc() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        isUploadingFile = true;
      });

      PlatformFile file1 = result.files.first;
      String fileName =
          "${DateTime.now().millisecondsSinceEpoch}${file1.extension}";

      FirebaseStorage storage = FirebaseStorage.instance;
      Reference ref = storage.ref().child(fileName);
      UploadTask uploadTask = ref.putFile(File(result.files.single.path!));

      try {
        TaskSnapshot snapshot = await uploadTask.whenComplete(() => {});
        String downloadURL = await snapshot.ref.getDownloadURL();

        setState(() {
          pickedFilePath = downloadURL;
          isUploadingFile = false;
        });
      } catch (e) {
        // Handle any errors that occurred during file upload
        setState(() {
          isUploadingFile = false;
        });
        print("Error uploading file: $e");
      }
    } else {
      print("Cancelled picker");
    }
  }

  var teacherDetails;
  var resNok;
  fetchClassteacher() async {
    var response = await UserAPI().getClassTeacher(
        context, widget.studntDetails['student_id'].toString());
    if (response != null && response['status'] == 'OK') {
      setState(() {
        teacherDetails = response['details'];
      });
      // print(specializationTitle);
      // print(specializationId);
    }
  }

  List<String> leaveNames = [];
  List<String> leaveIds = [];
  String initialType =
      "Select leave Type"; // Set an initial value for the dropdown
  bool isDropdownOpen = false;
  fetchLeaveTypes() async {
    var response = await UserAPI().getLeaveTypes(
      context,
      widget.studntDetails['student_id'].toString(),
    );
    if (response != null && response['status'] == 'OK') {
      setState(() {
        leaveNames = List<String>.from(response['details'].map(
          (leave) => leave['title'].toString(),
        ));
        leaveIds = List<String>.from(response['details'].map(
          (leave) => leave['leave_type_id'].toString(),
        ));
        initialType = leaveNames.isNotEmpty ? "Select Leave Type" : "";
      });
    } else {
      setState(() {
        leaveNames = []; // Clear the list if an error occurs
      });
    }
  }

  DateTime selectedFromDate = DateTime.now();
  DateTime selectedToDate = DateTime.now().add(Duration(days: 1));

  getDateformat(date) {
    var formatter = DateFormat('yyyy-MM-dd').format((date));
    return formatter;
  }

  Future<DateTime?> selectDate() async {
    final DateTime? picked = await showDatePicker(
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: tPrimaryColor,
                onPrimary: tWhite,
                onSurface: tPrimaryColor,
              ),
              textButtonTheme: TextButtonThemeData(
                  // style: TextButton.styleFrom(
                  //   foregroundColor: Colors.red,
                  // ),
                  ),
            ),
            child: child!,
          );
        },
        context: context,
        initialDate: selectedFromDate,
        firstDate: DateTime.now(),
        lastDate: DateTime(2101),
        initialEntryMode: DatePickerEntryMode.calendarOnly);
    log(picked.toString());
    return picked;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchClassteacher();
    fetchLeaveTypes();
  }

  final _formKey = new GlobalKey<FormState>();

  //write a program to reverse a

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: globalAppBar(context, "request_leave".tr),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: Column(
              children: [
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 2.h),
                  decoration: BoxDecoration(
                      color: tWhite,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [tBoxShadow]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'type_of_leave'.tr,
                        style: TextStyle(
                            color: tBlack,
                            fontSize: isTab(context) ? 8.sp : 11.sp,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: isTab(context) ? 1.h : 1.h),
                      leaveNames.isEmpty
                          ? Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(1.h),
                              decoration: BoxDecoration(
                                color: tBackground,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'No leave types defined',
                                style: TextStyle(
                                  color: tGray,
                                  fontWeight: FontWeight.w500,
                                  fontSize: isTab(context) ? 8.sp : 12.sp,
                                ),
                              ),
                            )
                          : Container(
                        padding: EdgeInsets.all(1.h),
                        decoration: BoxDecoration(
                          color: tBackground,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton2<String>(
                            customButton: Container(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    initialType,
                                    style: TextStyle(
                                      color: tGray,
                                      fontWeight: FontWeight.w500,
                                      fontSize: isTab(context) ? 8.sp : 12.sp,
                                    ),
                                  ),
                                  SizedBox(width: isTab(context) ? 19 : 19),
                                  Container(
                                    height: isTab(context) ? 30 : 25,
                                    width: isTab(context) ? 30 : 25,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(
                                      isDropdownOpen
                                          ? Icons.keyboard_arrow_up
                                          : Icons.keyboard_arrow_down,
                                      size: isTab(context) ? 40 : 30,
                                      color: tPrimaryColor,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            items: leaveNames.map((leaveName) {
                              return DropdownMenuItem<String>(
                                value: leaveName,
                                onTap: () {
                                  setState(() {
                                    //fetchLeaveTypes();
                                    print(leaveName);
                                  });
                                },
                                child: Text(
                                  leaveName,
                                  style: TextStyle(
                                    color: tGray,
                                    fontWeight: FontWeight.w500,
                                    fontSize: isTab(context) ? 8.sp : 12.sp,
                                  ),
                                ),
                              );
                            }).toList(),
                            onMenuStateChange: (value) {
                              setState(() {
                                //fetchLeaveTypes();
                                isDropdownOpen = value;
                              });
                            },
                            onChanged: (value) async {
                              SharedPreferences sharedPreferences =
                                  await SharedPreferences.getInstance();
                              setState(() {
                                //fetchLeaveTypes();
                                initialType = value!;
                              });
                              var idIndex = leaveNames.indexOf(value!);
                              var selectedLeaveId = leaveIds[idIndex];
                              print(idIndex.toString());
                              print(selectedLeaveId);
                              print(initialType);
                              print(leaveIds);
                              sharedPreferences.setString(
                                  'LEAVES_ID', selectedLeaveId);
                              print(leaveNames);
                            },
                            dropdownStyleData: DropdownStyleData(
                                decoration: BoxDecoration(
                                    color: tWhite,
                                    borderRadius: BorderRadius.circular(10))),
                          ),
                        ),
                      ),

                      // LeaveDropdown(
                      //   studntDetails: widget.studntDetails,
                      // ),
                      SizedBox(height: isTab(context) ? 3.h : 3.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("from_date".tr,
                                    style: TextStyle(
                                        color: tBlack,
                                        fontSize: isTab(context) ? 8.sp : 11.sp,
                                        fontWeight: FontWeight.w600)),
                                SizedBox(height: isTab(context) ? 1.h : 1.h),
                                GestureDetector(
                                  onTap: () async {
                                    var res = (await selectDate())!;

                                    setState(() {
                                      selectedFromDate = (res);
                                    });
                                    log(selectedFromDate.toString());
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: tBackground,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 2.w, vertical: 1.6.h),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Center(
                                          child: Text(
                                            // widget.coupon!.startDate
                                            //         .isEmpty
                                            //     ?
                                            "${getDateformat(selectedFromDate).toString()} ",
                                            // : "${DateTime.parse(widget.coupon!.startDate).day}  ${months[DateTime.parse(widget.coupon!.startDate).month]}",
                                            style: TextStyle(
                                                color: tGray,
                                                fontSize: isTab(context)
                                                    ? 9.sp
                                                    : 12.sp,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ),
                                        Spacer(),

                                        // SizedBox(width: 3.w),
                                        GestureDetector(
                                            onTap: () async {
                                              var res = (await selectDate())!;

                                              setState(() {
                                                selectedFromDate = (res);
                                              });
                                              log(selectedFromDate.toString());
                                            },
                                            child: Image.asset(
                                              Images.CALENDER_ICON,
                                              color: tPrimaryColor,
                                              scale: isTab(context) ? 3 : 4,
                                            ))
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Spacer(),
                          SizedBox(width: isTab(context) ? 2.5.h : 2.5.h),
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("to_date".tr,
                                    style: TextStyle(
                                        color: tBlack,
                                        fontSize: isTab(context) ? 8.sp : 11.sp,
                                        fontWeight: FontWeight.w600)),
                                SizedBox(height: isTab(context) ? 1.h : 1.h),
                                GestureDetector(
                                  onTap: () async {
                                    selectedToDate = (await selectDate())!;
                                    setState(() {});
                                  },
                                  child: Container(
                                    // height: 45,

                                    // width: width * 0.35,
                                    decoration: BoxDecoration(
                                      color: tBackground,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 2.w, vertical: 1.6.h),
                                    child:
                                        //  isEdit || widget.coupon == null
                                        //     ?
                                        Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Center(
                                          child: Text(
                                            // widget.coupon!.endDate.isEmpty
                                            //     ?
                                            "${getDateformat(selectedToDate).toString()}",
                                            // : "${DateTime.parse(widget.coupon!.endDate).day}  ${months[DateTime.parse(widget.coupon!.endDate).month]}",
                                            style: TextStyle(
                                                color: tGray,
                                                fontSize: isTab(context)
                                                    ? 9.sp
                                                    : 12.sp,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ),
                                        Spacer(),
                                        // SizedBox(width: 3.w),
                                        GestureDetector(
                                            onTap: () async {
                                              selectedToDate =
                                                  (await selectDate())!;
                                              setState(() {});
                                            },
                                            child: Image.asset(
                                              Images.CALENDER_ICON,
                                              color: tPrimaryColor,
                                              scale: isTab(context) ? 3 : 4,
                                            ))
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: isTab(context) ? 3.h : 3.h),

                      Text(
                        'leave_reason'.tr,
                        style: TextStyle(
                            color: tBlack,
                            fontSize: isTab(context) ? 8.sp : 11.sp,
                            fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: isTab(context) ? 1.5.h : 1.5.h),

                      GlobalTextFieldWidget2(
                        validators: (val) {
                          if (val.toString().isEmpty) {
                            return 'leave_reason_is_not_empty'.tr;
                          }
                        },
                        maxLines: 3,
                        controller: _reasonController,
                        hinttext: 'leave_reason'.tr,
                      ),
                      SizedBox(height: isTab(context) ? 2.h : 2.h),

                      Text('class_teacher'.tr,
                          style: TextStyle(
                              color: tBlack,
                              fontSize: isTab(context) ? 8.sp : 11.sp,
                              fontWeight: FontWeight.w600)),
                      SizedBox(height: isTab(context) ? 1.h : 1.h),
                      Container(
                        width: isTab(context) ? 90.w : 90.w,
                        padding: EdgeInsets.symmetric(
                            horizontal: 1.7.h, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: tBackground,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: teacherDetails == null
                            ? resNok != 'NOK'
                                ? Align(
                                    alignment: Alignment.center,
                                    child: Text('No data found'))
                                : Center(
                                    child: Lottie.asset(
                                      Images.NO_DATA_LOTTIE,
                                    ),
                                  )
                            : Text(
                                teacherDetails['name'] != null &&
                                        teacherDetails['name'] != ''
                                    ? teacherDetails['name'].toString()
                                    : "",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: tBlack,
                                    fontSize: isTab(context) ? 10.sp : 12.sp)),
                      ),

                      SizedBox(height: isTab(context) ? 3.h : 3.h),

                      GestureDetector(
                        onTap: () async {
                          await pickDoc();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 1.7.h, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: tBackground,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Container(
                              //   decoration: BoxDecoration(
                              //     color: tGray,
                              //     borderRadius: BorderRadius.circular(20),
                              //     border: Border.all(color: tPrimaryColor,width: 2,
                              //     )
                              //   ),
                              //   height:100,width: 100,child:  Image.network(pickedFilePath)):Text("upload image"),

                              pickedFilePath != null &&
                                      pickedFilePath.isNotEmpty
                                  ? Container(
                                      decoration: BoxDecoration(
                                        color: tGray,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: tPrimaryColor, width: 2),
                                      ),
                                      height: 100,
                                      width: 110,
                                      child: Image.network(
                                        pickedFilePath,
                                        fit: BoxFit.contain,
                                        loadingBuilder:
                                            (context, child, loadingProgress) {
                                          if (loadingProgress == null) {
                                            return child; // Image has loaded successfully
                                          }
                                          // Show shimmer while image is loading
                                          return Shimmer.fromColors(
                                            baseColor: Colors.grey.shade300,
                                            highlightColor:
                                                Colors.grey.shade100,
                                            child: Container(
                                              width: 100,
                                              height: 100,
                                        
                                              color:tGray,
                                            ),
                                          );
                                        },
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Text(
                                            'Image not available',
                                            style: TextStyle(
                                              color: tGray,
                                              fontSize:
                                                  isTab(context) ? 8.sp : 11.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          );
                                        },
                                      ),
                                    )
                                  : Text(
                                      'upload_document'.tr,
                                      style: TextStyle(
                                        color: tGray,
                                        fontSize: isTab(context) ? 8.sp : 11.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                              isUploadingFile
                                  ? Center(
                                      child: CircularProgressIndicator(
                                        color: tPrimaryColor,
                                      ),
                                    )
                                  : GestureDetector(
                                      onTap: () async {
                                        await pickDoc();
                                      },
                                      child: Container(
                                        // width: 10.h,
                                        height: isTab(context) ? 4.h : 4.h,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 3.w),
                                        decoration: BoxDecoration(
                                          color: tPrimaryColor,
                                          border:
                                              Border.all(color: tPrimaryColor),
                                          borderRadius:
                                              BorderRadius.circular(2),
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          "upload".tr,
                                          style: TextStyle(
                                              color: tWhite,
                                              fontWeight: FontWeight.w500,
                                              fontSize: isDesktop(context)
                                                  ? 3.5.sp
                                                  : isTab(context)
                                                      ? 10.sp
                                                      : 11.sp),
                                        ),
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: isTab(context) ? 2.h : 2.h),
                      // Container(
                      //   padding: EdgeInsets.only(left: 20.w, right: 20.w),
                      //   child: Button(
                      //     borderSide: BorderSide(
                      //       color: tPrimaryColor,
                      //     ),
                      //     color: tPrimaryColor,
                      //     textcolor: tWhite,
                      //     bottonText: 'Mark as complete',
                      //     onTap: (startLoading, stopLoading, btnState) async {
                      //       startLoading();

                      //       stopLoading();
                      //     },
                      //   ),
                      // ),

                      SizedBox(height: isTab(context) ? 2.h : 2.h),
                    ],
                  ),
                ),
                SizedBox(height: isTab(context) ? 2.h : 2.h),
                GestureDetector(
                  onTap: isLoading
                      ? null
                      : () async {
                          setState(() {
                            isLoading = true;
                          });

                          SharedPreferences sharedPreferences =
                              await SharedPreferences.getInstance();
                          // ignore: unnecessary_null_comparison
                          if (pickedFilePath != null) {
                            if (_formKey.currentState!.validate()) {
                              print("success");
                              print(_reasonController.text);
                              print(selectedFromDate.toString());
                              print(selectedToDate.toString());
                              var resNOK;
                              var res = await UserAPI().getLeaveRequest(
                                  context,
                                  widget.studntDetails['student_id'].toString(),
                                  sharedPreferences.getString('LEAVES_ID'),
                                  selectedFromDate.toString(),
                                  selectedToDate.toString(),
                                  _reasonController.text,
                                  pickedFilePath.toString());
                              if (res != null && res['status'] == 'OK') {
                                print('objectttttttttttttttttttttt');
                                Estu.navigateTo(
                                    context,
                                    LeaveReports(
                                      studntDetails: widget.studntDetails,
                                    ));
                              } else {
                                print('objecthhhhhhhhhhhhh');
                                setState(() {
                                  resNOK = res['status'];
                                  print(resNOK);
                                });
                              }
                            }
                          } else {
                            Estu.createAlert(context, 'oops'.tr,
                                "document_is_mandatory_field".tr);
                          }

                          setState(() {
                            isLoading = false;
                          });
                        },
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.45,
                    // margin: EdgeInsets.symmetric(
                    //     horizontal: isTab(context) ? 10.w : 20.w),
                    height: isTab(context) ? 4.5.h : 6.h,
                    decoration: BoxDecoration(
                      boxShadow: [tBoxShadow],
                      color: tPrimaryColor,
                      border: Border.all(color: tPrimaryColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "submit".tr,
                      style: TextStyle(
                          color: tWhite,
                          fontWeight: FontWeight.w700,
                          fontSize: isDesktop(context)
                              ? 3.5.sp
                              : isTab(context)
                                  ? 10.sp
                                  : 15.sp),
                    ),
                  ),
                ),
                SizedBox(height: isTab(context) ? 1.h : 1.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
