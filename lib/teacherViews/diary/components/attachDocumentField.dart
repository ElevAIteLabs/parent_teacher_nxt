import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class AttachDocument extends StatefulWidget {
  AttachDocument({required this.sendDoc});

  final Function(String) sendDoc;

  @override
  State<AttachDocument> createState() => _AttachDocumentState();
}

class _AttachDocumentState extends State<AttachDocument> {
  String imageUrl = '';
  bool gettigingDoc = false;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(
          horizontal: isTab(context) ? 3.5.w : 3.5.w,
          vertical: isTab(context) ? 2.h : 2.h),
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: tBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Show the image if imageUrl is not empty
          imageUrl.isNotEmpty 
            ? Container(
                height: 80,
                width: 80,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.error); // Show an error icon if image fails to load
                  },
                ),
              )
            : Text(
        'Upload image',
        style: GoogleFonts.nunito(
          fontSize: isTab(context) ? 10.sp : 12.sp, 
          color: tGray,
        ),
      ),
          
          // Upload button
          SizedBox(
            height: isTab(context) ? 40 : 40,
            width: isTab(context) ? 220 : 140,
            child: ElevatedButton(
              onPressed: () async {
                setState(() {
                  gettigingDoc = true;
                });

                var res = await Estu().getFileOrImageUrl();
                log('Uploaded URL >>> $res');

                if (res.isNotEmpty) {
                  setState(() {
                    imageUrl = res;
                    gettigingDoc = false;
                  });
                  widget.sendDoc(imageUrl);
                } else {
                  setState(() {
                    gettigingDoc = false;
                  });
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: tPrimaryColor,
              ),
              child: gettigingDoc
                  ? CircularProgressIndicator(color: tWhite)
                  : Text(
                imageUrl.isEmpty ? 'Upload' : 'Uploaded',
                style: GoogleFonts.nunito(
                  color: tWhite,
                  fontWeight: FontWeight.bold,
                  fontSize: isTab(context) ? 8.sp : 14.sp,
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
