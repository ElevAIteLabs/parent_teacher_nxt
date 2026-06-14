// import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
// import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/components/subjectmark_listview.dart';

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';

// import 'package:sizer/sizer.dart';
// import '../../../../globalWidgets/button.dart';
// import '../../../../providers/parentProvider.dart';

// // ignore: must_be_immutable
// class MarksheetUploadbottomsheetNewLayout extends StatefulWidget {
//   var data;
//   var subjectID;
//   var loadData;
//   MarksheetUploadbottomsheetNewLayout(
//       {this.data, this.loadData, this.subjectID});

//   @override
//   State<MarksheetUploadbottomsheetNewLayout> createState() =>
//       _MarksheetUploadbottomsheetNewLayoutState();
// }

// class _MarksheetUploadbottomsheetNewLayoutState
//     extends State<MarksheetUploadbottomsheetNewLayout> {
//   late int selectedIdx;
//   @override
//   @override
//   void initState() {
//     super.initState();
//     markController = TextEditingController();
//     percentController = TextEditingController();
//     gradeAndCgpaController = TextEditingController();
//     selectedIdx = -1;
//     endImg = null;
//     selectedId = marksTypeGpa.toString();
//     markController.text = widget.data['marks_scored'] == 0
//         ? ""
//         : widget.data['marks_scored'].toString();
//     selectedValue = widget.data['marks_type'] == 1 ? "Grade" : "CGPA";
//     selectedId =
//         widget.data['marks_type'] == 1 ? marksTypeGpa : marksTypePercentage;
//     gradeAndCgpaController.text = widget.data['marks_type'] == 1
//         ? widget.data['grade'].toString()
//         : widget.data['cgpa'].toString();
//     percentController.text = widget.data['pecentage'] == 0
//         ? ""
//         : widget.data['pecentage'].toString();
//     final provider = Provider.of<PartnerProvider>(context, listen: false);
//     var img =
//         widget.data['marks_sheet'] == "" || widget.data['marks_sheet'] == null
//             ? null
//             : widget.data['marks_sheet'].toString();
//     provider.storeMarsheetImage(img);

//     // markController.text = widget.data['marks_scored'] == 0 ? "" : widget.data['marks_scored'].toString();
//   }

//   var endImg;
//   bool isImageUploading = false;
//   late TextEditingController markController;
//   late TextEditingController percentController;
//   late TextEditingController gradeAndCgpaController;

//   var examData;
//   var examNOK;
//   var errorMessage;
//   List<String> dropDownList = ["CGPA", "Grade"];
//   var selectedValue = "CGPA";
//   var selectedId;

//   final TextEditingController sub1Controller = TextEditingController();
//   final TextEditingController sub2Controller = TextEditingController();
//   final TextEditingController sub3Controller = TextEditingController();
//   final TextEditingController sub4Controller = TextEditingController();
//   final TextEditingController sub5Controller = TextEditingController();
//   final TextEditingController sub6Controller = TextEditingController();
//   final _formKey = GlobalKey<FormState>();
//   // bool _isValid = true;

//   String? _validateInput(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'This field cannot be empty';
//     } else if (int.tryParse(value) == null) {
//       return 'Please enter a valid number';
//     }
//     return null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//         key: _formKey, // Associate the form key with the Form widget
//         child: Container(
//             margin: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
//             child: Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         widget.data['student'] == null
//                             ? ""
//                             : widget.data['student']['student_name'],
//                         style: GoogleFonts.nunito(
//                             color: Colors.green,
//                             fontSize: 16.sp,
//                             fontWeight: FontWeight.w700),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           final provider = Provider.of<PartnerProvider>(context,
//                               listen: false);
//                           provider.storeMarsheetImage(null);
//                           widget.loadData();
//                           Estu.navigateBack(context);
//                         },
//                         child: Container(
//                           padding:
//                               EdgeInsets.symmetric(vertical: 8, horizontal: 8),
//                           decoration: BoxDecoration(
//                               boxShadow: [tBoxShadow],
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(8)),
//                           child: Icon(
//                             Icons.close,
//                             color: Colors.black,
//                             size: 25.0,
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//                 Row(
//                   children: [
//                     Text(
//                       "Upload",
//                       style: GoogleFonts.nunito(
//                           color: Colors.black,
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w700),
//                     ),
//                     SizedBox(
//                       width: 1.w,
//                     ),
//                     Text(
//                       widget.data['student'] == null
//                           ? ""
//                           : widget.data['student']['student_name'],
//                       style: GoogleFonts.nunito(
//                           color: Colors.green,
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w700),
//                     ),
//                     SizedBox(
//                       width: 1.w,
//                     ),
//                     Text(
//                       "Marks",
//                       style: GoogleFonts.nunito(
//                           color: Colors.black,
//                           fontSize: 12.sp,
//                           fontWeight: FontWeight.w700),
//                     ),
//                   ],
//                 ),
//                 Container(
//                   margin: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
//                   decoration: BoxDecoration(
//                       color: tgreen.withOpacity(0.2),
//                       borderRadius: BorderRadius.circular(10)),
//                   height: 0.3.h,
//                   width: double.infinity,
//                 ),
//                 CustomListViewWidget(
//                   isValid: true,
//                   sub1Controller: sub1Controller,
//                   sub2Controller: sub2Controller,
//                   sub3Controller: sub3Controller,
//                   sub4Controller: sub4Controller,
//                   sub5Controller: sub5Controller,
//                   sub6Controller: sub6Controller,
//                 ),
//                 SizedBox(
//                   height: 1.h,
//                 ),
//                 errorMessage == null
//                     ? SizedBox()
//                     : Align(
//                         alignment: Alignment.center,
//                         child: Text(
//                           errorMessage.toString(),
//                           style: GoogleFonts.nunito(
//                               color: tred,
//                               fontSize: 10.sp,
//                               fontWeight: FontWeight.w700),
//                         ),
//                       ),
//                 SizedBox(
//                   height: 1.h,
//                 ),
//                 Align(
//                   alignment: Alignment.bottomCenter,
//                   child: Button(
//                       borderSide: BorderSide(color: tgreen),
//                       color: tgreen,
//                       width: 50.w,
//                       height: 6.5.h,
//                       textcolor: Colors.white,
//                       bottonText: 'Submit',
//                       onTap: (startLoading, stopLoading, btnState) async {
//                         startLoading();
//                         if (_formKey.currentState!.validate()) {
//                           // If the form is valid, perform your action
//                           print("Form is valid");
//                         } else {
//                           // If the form is not valid, do something else
//                           print("Form is invalid");
//                         }
//                         // Estu.navigateTo(context, SelectSubjectPage());
//                         stopLoading();
//                       }),
//                 ),
//               ],
//             )));
//   }
// }
