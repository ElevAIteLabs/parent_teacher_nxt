// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../responsive.dart';

class RejectBottomsheet extends StatefulWidget {
  RejectBottomsheet(
      {Key? key, required this.rejectRequest, required this.requestId})
      : super(key: key);
  Function rejectRequest;
  String requestId;
  @override
  State<RejectBottomsheet> createState() => _RejectBottomsheetState();
}

class _RejectBottomsheetState extends State<RejectBottomsheet> {
  final _reasonTextController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _reasonTextController.dispose();
    super.dispose();
  }

  final border = OutlineInputBorder(
    borderSide: BorderSide(color: tPrimaryColor, width: 1.5),
    borderRadius: BorderRadius.all(
      Radius.circular(
        5.0,
      ),
    ),
  );

  final errorBorder = OutlineInputBorder(
    borderSide: BorderSide(color: tred, width: 1.5),
    borderRadius: BorderRadius.all(
      Radius.circular(
        5.0,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isTab(context) ? 8.w : 8.w),
      height: MediaQuery.of(context).size.height * 0.4,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(
              height: isTab(context) ? 10 : 10,
            ),
            Center(
              child: Container(
                height: isTab(context) ? 5 : 5,
                width: isTab(context) ? 70 : 70,
                decoration: BoxDecoration(
                    color: tBlack,
                    borderRadius: BorderRadius.all(Radius.circular(10))),
              ),
            ),
            SizedBox(
              height: isTab(context) ? 20 : 20,
            ),
            Text(
              'Reason for rejection',
              style: GoogleFonts.nunito(
                color: mtext,
                fontSize: isTab(context) ? 8.sp : 15.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(
              height: isTab(context) ? 10 : 10,
            ),
            TextFormField(
              controller: _reasonTextController,
              validator: (v) {
                if (v!.isEmpty) {
                  return 'Please write reason';
                } else {
                  return null;
                }
              },
              minLines: 3,
              maxLines: 4,
              decoration: InputDecoration(
                fillColor: tBackground,
                filled: true,
                hintText: "Enter reason here",
                hintStyle: GoogleFonts.nunito(
                  fontWeight: FontWeight.w600,
                  color: tlightblack,
                  fontSize: isTab(context) ? 10.sp : 12.sp,
                ),
                enabledBorder: border,
                focusedBorder: border,
                errorBorder: errorBorder,
                focusedErrorBorder: errorBorder,
              ),
            ),
            SizedBox(
              height: isTab(context) ? 20 : 20,
            ),
            Center(
              child: Container(
                height: isTab(context) ? 40 : 40,
                width: isTab(context) ? 40.w : 40.w,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: tred,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      widget.rejectRequest(
                          widget.requestId, _reasonTextController.text);
                    } else {}
                  },
                  child: Text(
                    'Reject',
                    style: TextStyle(
                      color: tWhite,
                      fontSize: isTab(context) ? 10.sp : 12.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                //  Button(
                //     borderSide: BorderSide(
                //       color: tred,
                //     ),
                //     color: tred,
                //     textcolor: tWhite,
                //     bottonText: 'Submit',
                //     onTap: (startLoading, stopLoading, btnState) async {
                //       // startLoading();
                //     }),
              ),
            )
          ],
        ),
      ),
    );
  }
}
