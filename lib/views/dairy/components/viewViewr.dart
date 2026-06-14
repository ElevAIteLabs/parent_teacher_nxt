import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
// import 'package:pdf_viewer_plugin/pdf_viewer_plugin.dart';

import 'package:http/http.dart' as http;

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
    // final PathProviderFoundation providerFoundation = PathProviderFoundation();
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
        //  appBar: AppBar(
   
 
        //   title: Text('PDF Viewer'),
        // ),
        // body: pdfFlePath != null
        //     ?  pdf(path: pdfFlePath!)
        //     : Center(
        //         child: CircularProgressIndicator(
        //           color: tPrimaryColor,
        //         ),
        //       ),
        );
  }
}
