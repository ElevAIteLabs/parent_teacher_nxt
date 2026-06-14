// import 'package:flutter/services.dart';
// import 'package:flutter_windowmanager/flutter_windowmanager.dart';

// class SecureScreen {
//   static const _channel = MethodChannel('com.example.app/secure');

//   static Future<void> enableSecureScreen() async {
//     try {
//       await FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
//       await _channel.invokeMethod('enableSecureScreen');
//     } on PlatformException catch (e) {
//       print("Failed to enable secure screen: ${e.message}");
//     }
//   }

//   static Future<void> disableSecureScreen() async {
//     try {
//       await FlutterWindowManager.clearFlags(FlutterWindowManager.FLAG_SECURE);
//       await _channel.invokeMethod('disableSecureScreen');
//     } on PlatformException catch (e) {
//       print("Failed to disable secure screen: ${e.message}");
//     }
//   }
// }
