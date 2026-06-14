
import 'dart:io';
// import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';

class DownloadPdfPage extends StatefulWidget {
  @override
  _DownloadPdfPageState createState() => _DownloadPdfPageState();
}

class _DownloadPdfPageState extends State<DownloadPdfPage> {
  final String url = 'https://app.nxtschools.com/site/generate-exam-wise-marksheet?id=386&exam_id=3';

  Future<void> downloadFile() async {
    // Request permissions
    if (await Permission.storage.request().isGranted) {
      try {
        // Create a Dio instance
        // Dio dio = Dio();

        // Get the directory to save the file
        Directory directory = await getApplicationDocumentsDirectory();
        String filePath = '${directory.path}/downloaded_file.pdf';

        // Download the file
        // await dio.download(url, filePath);

        print('File downloaded to $filePath');
      } catch (e) {
        print('Error occurred: $e');
      }
    } else {
      print('Permission denied');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
   
 scrolledUnderElevation: 0.0,
        title: Text('Download PDF'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: downloadFile,
          child: Text('Download PDF'),
        ),
      ),
    );
  }
}
