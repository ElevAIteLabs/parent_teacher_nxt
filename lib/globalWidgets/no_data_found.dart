import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class NoDataFound extends StatelessWidget {
  final String message;

  const NoDataFound({
    Key? key,
    this.message = 'no_data_found',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Text(
        message.tr,  // Assuming you're using a localization package like easy_localization
        style: GoogleFonts.nunito(
          fontSize: MediaQuery.of(context).size.width > 600 ? 10.sp : 11.sp,
          color: Colors.grey.withOpacity(0.9),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
