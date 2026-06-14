// ignore_for_file: unused_local_variable

import 'dart:io';

import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider_foundation/path_provider_foundation.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
// import 'package:pdf_viewer_plugin/pdf_viewer_plugin.dart';
import 'package:http/http.dart' as http;
import 'package:sizer/sizer.dart';

import '../../globalFuctions/globalFunctions.dart';
import '../../responsive.dart';

class PDFWebView extends StatefulWidget {
  final String pdfUrl; // The URL of the PDF file you want to view

  PDFWebView({required this.pdfUrl});

  @override
  State<PDFWebView> createState() => _PDFWebViewState();
}

class _PDFWebViewState extends State<PDFWebView> {
  String? pdfFlePath;

  Future<String> downloadAndSavePdf() async {
    final PathProviderPlatform provider = PathProviderPlatform.instance;
    final PathProviderFoundation providerFoundation = PathProviderFoundation();
    final directory = await provider.getApplicationDocumentsPath();
    final file = File('${directory}/sample.pdf');
    if (await file.exists()) {
      return file.path;
    }
    final response = await http.get(Uri.parse(widget.pdfUrl));
    await file.writeAsBytes(response.bodyBytes);
    return file.path;
  }

  void loadPdf() async {
    pdfFlePath = await downloadAndSavePdf();
    setState(() {});
  }

  @override
  void initState() {
    loadPdf();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
   
 scrolledUnderElevation: 0.0,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Estu.navigateBack(context);
          },
          child: Container(
            margin: EdgeInsets.all(12),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: tGray, width: 1)),
            child: Icon(
              Icons.keyboard_arrow_left,
              color: tBlack,
              size: isTab(context) ? 20 : 30,
            ),
          ),
        ),
        backgroundColor: tWhite,
        title: Text(
          'View Document',
          style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 14.sp,
              fontWeight: FontWeight.w700),
        ),
      ),
      // body: pdfFlePath != null
      //     ? PdfView(path: pdfFlePath!)
      //     : Center(
      //         child: CircularProgressIndicator(
      //           color: tPrimaryColor,
      //         ),
      //       ),
    );
  }
}
