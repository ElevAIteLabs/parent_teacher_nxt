import 'dart:developer';
import 'dart:io';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:url_launcher/url_launcher.dart';

// import '../../../../constants/constants.dart';

class Updatepage extends StatelessWidget {
 const Updatepage({super.key, this.playLink, this.iosLink, this.iosLinkKey, this.playLinkKey});
  final playLink;
 
  final iosLink;
  final iosLinkKey;
  final playLinkKey;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Text(
                'Time to Update',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: tBlack.withOpacity(.7)),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              // 'We added lot of new features and fix some bugs to make your experience as smooth as possible',
              "We are excited to announce the latest update to our Estudent app!",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: tBlack.withOpacity(.7)),
            ),
            Text(
              " Our team has been working hard to improve your experience and provide you with even better features.",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: tBlack.withOpacity(.7)),
            ),
            const SizedBox(height: 50),
            InkWell(
              // onTap: () {
              //   if (Platform.isIOS) {
              //     if (iosLinkKey) {
              //       launchUrl(
              //         Uri.parse(iosLink),
              //         mode: LaunchMode.externalApplication,
              //       );
              //     } else {
              //       Get.snackbar("oops", "No Link available");
              //     }
              //   } else {
              //     launchUrl(
              //       Uri.parse(playLink),
              //       mode: LaunchMode.externalApplication,
              //     );
              //   }
              // },
              onTap: () {
                  print('playLink');
                    print(playLink);
                if (Platform.isIOS) {
                  if (iosLinkKey) {
                    launchUrl(
                      Uri.parse(iosLink),
                      mode: LaunchMode.externalApplication,
                    );
                  } else {
                    Get.snackbar("Oops", "No iOS Link available");
                  }
                } else {
                  if (playLinkKey) {
                    print('playLink');
                    print(playLink);
                    launchUrl(
                      Uri.parse(playLink),
                      mode: LaunchMode.externalApplication,
                    );
                  } else {
                    Get.snackbar("Oops", "No Android Link available");
                  }
                }
              },

              // onTap: () {
              //   launchUrl(
              //     Uri.parse(playLink),
              //     mode: LaunchMode.externalApplication,
              //   );
              // },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 15),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                decoration: BoxDecoration(
                  color: tPrimaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    'UPDATE',
                    style: TextStyle(
                        color: tWhite,
                        fontWeight: FontWeight.w600,
                        fontSize: 15),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Center(
              child: InkWell(
                onTap: () {
                  SystemChannels.platform.invokeMethod('SystemNavigator.pop');

                  log('Quit');
                },
                child: Center(
                  child: SizedBox(
                    height: 50,
                    child: Text(
                      'Not Now',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: tBlack),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
