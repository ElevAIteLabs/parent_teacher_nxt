// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:mnc_identifier_face/mnc_identifier_face.dart';
// import 'package:mnc_identifier_face/model/liveness_detection_result_model.dart';

// class LiveFaceDetect extends StatefulWidget {
//   const LiveFaceDetect({Key? key}) : super(key: key);

//   @override
//   State<LiveFaceDetect> createState() => _LiveFaceDetectState();
// }

// class _LiveFaceDetectState extends State<LiveFaceDetect> {
//   LivenessDetectionResult? livenessResult;
//   final _mncIdentifierFacePlugin = MncIdentifierFace();

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text('Liveness Identifier Example'),
//         ),
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               GestureDetector(
//                 onTap: () {
//                   print('Liveness Data:');
//                   print(livenessResult?.toJson().toString());
//                 },
//                 child: Text(
//                   livenessResult?.toJson().toString() ?? "Data still empty",
//                   textAlign: TextAlign.center,
//                 ),
//               ),
//               if (livenessResult?.detectionResult != null) 
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: livenessResult!.detectionResult.length,
//                     itemBuilder: (context, index) {
//                       final detection = livenessResult!.detectionResult[index];
//                       return Column(
//                         children: [
//                           Text(
//                             detection.detectionMode ?? 'Unknown',
//                             style: const TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                           if (detection.imagePath != null)
//                             Padding(
//                               padding: const EdgeInsets.symmetric(vertical: 10.0),
//                               child: Image.file(
//                                 File(detection.imagePath!),
//                                 width: 200,
//                                 height: 200,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                         ],
//                       );
//                     },
//                   ),
//                 ),
//               ElevatedButton(
//                 onPressed: () async {
//                   livenessResult =
//                       await _mncIdentifierFacePlugin.startLivenessDetection();
//                   setState(() {});
//                 },
//                 child: const Text("START LIVENESS IDENTIFIER"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
