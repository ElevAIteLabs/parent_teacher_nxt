import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/button.dart';
import 'package:NXT_School_managment_teacher_parent/globalWidgets/teacherGlobalWidgets/leadingIcon.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/MarkSheetScreen/components/total_student_screens.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class AnnualScreen extends StatefulWidget {
  const AnnualScreen({Key? key, this.examName, this.className})
      : super(key: key);
  final examName;
  final className;

  @override
  State<AnnualScreen> createState() => _AnnualScreenState();
}

class _AnnualScreenState extends State<AnnualScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
   
 scrolledUnderElevation: 0.0,
        backgroundColor: tWhite,
         
        leading: LeadingIcon(),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.examName.toString(),
              style: GoogleFonts.nunito(
                color: tBlack,
                fontSize: isTab(context) ? 10.sp : 15.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              widget.className.toString(),
              style: GoogleFonts.nunito(
                color: tGray,
                fontSize: isTab(context) ? 10.sp : 10.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //  Row(
            //     children: [
            //       Expanded(
            //         child: Container(
            //           height: isTab(context) ? 5.h : 5.h,
            //           decoration: BoxDecoration(
            //               boxShadow: [tBoxShadow],
            //               color: tWhite,
            //               borderRadius: BorderRadius.all(Radius.circular(6))),
            //           child: TextFormField(
            //             //controller: searchController,
            //             // onEditingComplete: () {
            //             //   log(searchController.text);
            //             //   // var text = searchController..text;
            //             //   // log(text.toString());
            //             //   if (widget.searchList.isNotEmpty) {
            //             //     widget.getSearch(widget.searchList, searchController.text);
            //             //   } else {
            //             //     widget.getSearch(searchController.text);
            //             //   }
            //             // },
            //             maxLines: 1,
            //             textInputAction: TextInputAction.search,
            //             decoration: InputDecoration(
            //               enabledBorder: OutlineInputBorder(
            //                 borderRadius: BorderRadius.circular(10),
            //                 borderSide: BorderSide(
            //                     color: tWhite.withOpacity(0.5), width: 1.5),
            //               ),
            //               contentPadding: EdgeInsets.symmetric(
            //                   vertical: isTab(context) ? 10 : 10,
            //                   horizontal: isTab(context) ? 12 : 12),
            //               focusedBorder: OutlineInputBorder(
            //                 borderRadius: BorderRadius.circular(10),
            //                 borderSide: BorderSide(
            //                     color: tWhite.withOpacity(0.5),
            //                     width: isTab(context) ? 1.5 : 1.5),
            //               ),
            //               border: OutlineInputBorder(
            //                 borderRadius: BorderRadius.circular(10),
            //                 borderSide: BorderSide(
            //                     color: tWhite.withOpacity(0.5),
            //                     width: isTab(context) ? 1.5 : 1.5),
            //               ),
            //               focusedErrorBorder: OutlineInputBorder(
            //                 borderRadius: BorderRadius.circular(10),
            //                 borderSide: BorderSide(
            //                     color: tWhite.withOpacity(0.5),
            //                     width: isTab(context) ? 1.5 : 1.5),
            //               ),
            //               errorBorder: OutlineInputBorder(
            //                 borderRadius: BorderRadius.circular(10),
            //                 borderSide: BorderSide(
            //                     color: tWhite.withOpacity(0.5),
            //                     width: isTab(context) ? 1.5 : 1.5),
            //               ),
            //               filled: true,
            //               fillColor: tWhite,
            //               isDense: true,
            //               hintText: 'Search students',
            //               hintStyle: TextStyle(
            //                   fontSize: isTab(context) ? 10.sp : 12.sp,
            //                   color: tGray),
            //               prefixIcon: Image.asset(
            //                 Images.SEARCH,
            //                 scale: isTab(context) ? 2 : 3,
            //               ),
            //               // IconButton(
            //               //     onPressed: () {},
            //               //     icon: Icon(
            //               //       Icons.search,
            //               //       size: 35,
            //               //       color: tGray,
            //               //     ))
            //             ),
            //           ),
            //         ),
            //       ),
            //       SizedBox(
            //         width: isTab(context) ? 2.w : 2.w,
            //       ),
            //       InkWell(
            //         onTap: () {
            //           // widget.getSort();
            //         },
            //         child: Container(
            //           padding: EdgeInsets.symmetric(
            //               vertical: isTab(context) ? 0.1.h : 0.7.h,
            //               horizontal: isTab(context) ? 1.5.w : 2.5.w),
            //           decoration: BoxDecoration(
            //               color: tWhite,
            //               borderRadius: BorderRadius.circular(6),
            //               boxShadow: [tBoxShadow]),
            //           child: Row(
            //             children: [
            //               Image.asset(
            //                 Images.ARROWDOWN,
            //                 scale: isTab(context) ? 3 : 4,
            //               ),
            //               SizedBox(
            //                 width: 2.w,
            //               ),
            //               Column(
            //                 children: [
            //                   Text(
            //                     'A',
            //                     style: TextStyle(
            //                         color: tBlack,
            //                         fontSize: isTab(context) ? 7.sp : 8.sp,
            //                         fontWeight: FontWeight.w600),
            //                   ),
            //                   SizedBox(
            //                     height: isTab(context) ? 0.1.h : 0.1.h,
            //                   ),
            //                   Text(
            //                     'Z',
            //                     style: TextStyle(
            //                         color: tBlack,
            //                         fontSize: isTab(context) ? 7.sp : 8.sp,
            //                         fontWeight: FontWeight.w600),
            //                   ),
            //                   SizedBox(
            //                     height: isTab(context) ? 0.5.h : 0.5.h,
            //                   ),
            //                 ],
            //               ),
            //             ],
            //           ),
            //         ),
            //       )
            //     ],
            //   ),
            // SizedBox(
            //   height: isTab(context) ? 2.h : 2.h,
            // ),
            Container(
              padding: EdgeInsets.all(50),
              // width: 343,
              // height: 210,
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                shadows: [
                  BoxShadow(
                    color: Color(0x28000000),
                    blurRadius: 4,
                    offset: Offset(0, 0),
                    spreadRadius: 0,
                  )
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Oops!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF24843A),
                      fontSize: isTab(context) ? 20.sp : 23.sp,
                      fontWeight: FontWeight.w800,
                      height: 0,
                    ),
                  ),
                  SizedBox(
                    height: 1.h,
                  ),
                  Text(
                    'No Marksheet Uploaded Yet',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF0A0A0A),
                      fontSize: isTab(context) ? 16.sp : 18.sp,
                      fontWeight: FontWeight.w400,
                      height: 0,
                    ),
                  ),
                  SizedBox(
                    height: 3.h,
                  ),
                  Text(
                    'Upload Marksheet',
                    // textAlign: TextAlign.start,
                    style: TextStyle(
                      color: Color(0xFF0A0A0A),
                      fontSize: isTab(context) ? 10.sp : 12.sp,
                      fontWeight: FontWeight.w700,
                      height: 0,
                    ),
                  ),
                  SizedBox(
                    height: isTab(context) ? 0.5.h : 0.5.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '4th (A)',
                        style: TextStyle(
                          color: Color(0xFF24843A),
                          fontSize: isTab(context) ? 10.sp : 12.sp,
                          fontWeight: FontWeight.w700,
                          height: 0,
                        ),
                      ),
                      SizedBox(
                        width: isTab(context) ? 0.5.w : 0.5.w,
                      ),
                      Text(
                        'class',
                        style: TextStyle(
                          color: Color(0xFF24843A),
                          fontSize: isTab(context) ? 10.sp : 12.sp,
                          fontWeight: FontWeight.w400,
                          height: 0,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: isTab(context) ? 2.h : 2.h,
                  ),
                  Button(
                    bottonText: "Start Upload",
                    borderSide: BorderSide(
                      color: tPrimaryColor,
                    ),
                    onTap: (startLoading, stopLoading, btnState) async {
                      // Navigator.of(dialogContext).pop();
                      // FilePickerResult? result =
                      //     await FilePicker.platform.pickFiles(
                      //   type: FileType.custom,
                      //   allowedExtensions: ['pdf'],
                      // );
                      // print("result");
                      // if (result != null) {
                      //   PlatformFile file = result.files.first;
                      //   print("File Path: ${file.path}");
                      //   File _file = File(file.path.toString());
                      //   FirebaseStorage storage = FirebaseStorage.instance;
                      //   Reference ref = storage.ref().child(
                      //       file.path.toString() + DateTime.now().toString());
                      //   UploadTask uploadTask = ref.putFile(_file);
                      //   print(uploadTask);
                      //   uploadTask.then((res) async {
                      //     var url = await res.ref.getDownloadURL();
                      //     print(url);
                      //   });
                      // } else {
                      //   print('Failed');
                      //   // User canceled the picker
                      // }
                      // print("result");
                      Estu.navigateTo(
                          context,
                          TotalStudents(
                            className: widget.className,
                            examName: widget.examName,
                          ));
                    },
                    color: tPrimaryColor,
                    textcolor: tWhite,
                    height: isTab(context) ? 6.h : 6.h,
                    width: isTab(context) ? 50.w : 50.w,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
