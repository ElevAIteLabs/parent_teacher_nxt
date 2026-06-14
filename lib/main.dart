import 'dart:convert';
import 'dart:io';

import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/bottomNavigation.dart/bottomNavigation.dart';
import 'package:NXT_School_managment_teacher_parent/updatescreen.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/apptypeScreen.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';

import 'package:NXT_School_managment_teacher_parent/providers/parentProvider.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/classProvider.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/dairyProvider.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/homeProvider.dart';
import 'package:NXT_School_managment_teacher_parent/providers/teacherProviders/themeProvider.dart';
// import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
import 'package:NXT_School_managment_teacher_parent/translations.dart';

import 'package:NXT_School_managment_teacher_parent/views/choose_student_card/choose_studentcard.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import 'providers/teacherProviders/attendenceProvider.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('Handling a background message ${message.notification}');
//   await AwesomeNotifications().createNotification(
//   content: NotificationContent(
//   id: 1,
//     channelKey: 'basic_channel',
//     title: message.data['title'],
//     body: message.data['body'],
//     wakeUpScreen: true,
//     fullScreenIntent: true,
//     autoDismissible: false,
//     category: NotificationCategory.Call,
//     locked: true,
//     displayOnForeground: true,
//   ),
//   actionButtons: [
//     NotificationActionButton(
//       key: 'accept',
//       label: 'Accept',
//     ),
//     NotificationActionButton(
//       isDangerousOption: true,
//       key: 'reject',
//       label: 'Reject',
//     ),
//   ],
// );
}

AndroidNotificationChannel? channel;

Future<void> showNotification(message) async {
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails(
    'your_channel_id',
    'your_channel_name',
    // 'your_channel_description',
    importance: Importance.high,
    priority: Priority.high,
    showWhen: false,
    channelShowBadge: true,
  );
  const NotificationDetails platformChannelSpecifics =
      NotificationDetails(android: androidPlatformChannelSpecifics);

  await flutterLocalNotificationsPlugin.show(
    0,
    message.notification?.title ?? '',
    message.notification?.body ?? '',
    platformChannelSpecifics,
    payload: message.data.toString(),
  );
}

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  // await NotificationController.initializeLocalNotifications();
  // Initialize ConnectivityController

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');
  // const DarwinInitializationSettings initializationSettingsDarwin =
  //     DarwinInitializationSettings(
  //         onDidReceiveLocalNotification: onDidReceiveLocalNotification);
  // const IOSInitializationSettings initializationSettingsIOS = IOSInitializationSettings();

  // const IOSInitializationSettings initializationSettingsIOS = IOSInitializationSettings();
  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
    // iOS: initializationSettingsDarwin,
    // iOS: initializationSettingsIOS
  );
  await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  // await authWeb.FirebaseAuthWeb.instance.signInAnonymously();
  await Permission.notification.isDenied.then((value) {
    if (value) {
      Permission.notification.request();
    }
  });
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  SharedPreferences sharedPrefs = await SharedPreferences.getInstance();

  var authCode = sharedPrefs.getString('authCode');
  var checkAuth = '1';
  var userRole;
  if (authCode != null) {
    var check = await UserAPI().checkApi(authCode);
    print("authCode>>>>> $authCode");
    print(check);
    print("CheckAuthcode");
    if (check != null && check['status'] == 'OK') {
      userRole = check['detail']['user_role'];
      checkAuth = '1';
    } else {
      checkAuth = '';
    }
  } else {
    checkAuth = '';
  }

  print("checkAuth>>>>> $checkAuth");

  print("checkAuth>>>>> $checkAuth");
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  return runApp(MyApp(
    checkAuth: checkAuth,
    userRole: userRole,
  ));
}

int currentYear = DateTime.now().year;

class MyApp extends StatefulWidget {
  const MyApp({Key? key, this.checkAuth, this.languagecode, this.userRole})
      : super(key: key);
  final String? checkAuth;
  final String? languagecode;
  final String? userRole;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  void initState() {
    final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
    _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Received message: ${message.notification?.title}');
      showNotification(message);
    });

    super.initState();
  }

  var configdata;
  Future<int> getupdate() async {
    print('Starting update check...');
    try {
      final FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;
      await remoteConfig.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval: const Duration(seconds: 1),
      ));

      bool updated = await remoteConfig.fetchAndActivate();
      print('Remote Config updated: $updated');
      print('gettt herer');
      print(remoteConfig.getString('Nxtschool'));
      final res = remoteConfig.getString('Nxtschool');
      if (res.isNotEmpty) {
        print('Config data: $res');
        configdata = json.decode(res);
        print(configdata);

        PackageInfo packageInfo = await PackageInfo.fromPlatform();
        int appVersion = int.parse(packageInfo.buildNumber);

        // Extract store version from the Remote Config value
        int storeVersion;
        if (Platform.isIOS) {
          if (configdata.containsKey('IosVersion')) {
            storeVersion = int.parse(configdata['IosVersion'].split('+')[1]);
          } else {
            storeVersion = 0;
          }
        } else {
          if (configdata.containsKey('Version')) {
            // Split version string by '+' and parse the build number part
            storeVersion = int.parse(configdata['Version'].split('+')[1]);
            print('storeVersion>>>>>>>>>>$storeVersion');
          } else {
            storeVersion = 0;
          }
        }

        if (appVersion < storeVersion) {
          print(
              'Update available. App version: $appVersion, Store version: $storeVersion');
          print(configdata['playlink']);
          print(configdata);
          Estu.navigateTo(
            context,
            Updatepage(
              playLink: configdata['playlink'], // Ensure key name consistency
              iosLink: configdata['iosLink'], // Add key if necessary
              iosLinkKey: configdata.containsKey('iosLink'),
              playLinkKey: configdata.containsKey('playlink'),
            ),
          );
          return 1; // Indicate update available
        } else {
          print('App is up-to-date.');
          return 0; // Indicate no update available
        }
      } else {
        print('No data received from Remote Config.');
        return 0; // Indicate no update available
      }
    } catch (e) {
      print('Error in getupdate(): $e');
      return 0; // Indicate no update available
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ParentProvider>(
          create: (context) => ParentProvider(),
        ),
        ChangeNotifierProvider<ThemeProvider>(
            create: (context) => ThemeProvider()),
        ChangeNotifierProvider<AttendenceProvider>(
            create: (context) => AttendenceProvider()),
        ChangeNotifierProvider<DairyProvider>(
            create: (context) => DairyProvider()),
        ChangeNotifierProvider<ClassDetailsProvider>(
            create: (context) => ClassDetailsProvider()),
        ChangeNotifierProvider<HomeProvider>(
            create: (context) => HomeProvider()),
      ],
      child: Sizer(builder: (context, orientation, screenType) {
        return GetMaterialApp(
          translations: LanguageTranslations(),
          color: tPrimaryColor,
          title: 'Nxtschool',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            fontFamily: 'WixMadefor',
            appBarTheme: AppBarTheme(
              color:
                  tWhite, // Ensure the app bar's background color is set to white

              shadowColor:
                  Colors.grey.withOpacity(0.5), // Set default shadow color
            ),
            primaryColor: Colors.blue, // This is your base color
            scaffoldBackgroundColor:
                tBackgraundColor, // Background color of the app
            pageTransitionsTheme: PageTransitionsTheme(
              builders: {
                TargetPlatform.android: CustomPageTransitionBuilder(),
              },
            ),
            colorScheme: ColorScheme.fromSwatch().copyWith(
              primary: Colors.blue, // Primary color of your app
              secondary: Colors.green, // Accent color
            ),
          ),
          locale: widget.languagecode == null
              ? Get.deviceLocale
              : Locale(widget.languagecode!),
          home: Scaffold(
            body: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/splashScreen.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedSplashScreen(
                    duration: 1000,
                    splash: Image.asset(
                      Images.Logo,
                      scale: 5,
                    ),
                    splashIconSize: 500,
                    nextScreen: FutureBuilder<int>(
                      future: getupdate(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done) {
                          if (snapshot.hasData) {
                            int updateResult = snapshot.data!;
                            if (updateResult == 1) {
                              return Updatepage(
                                playLink: configdata['playlink'],
                                iosLink: configdata['iosLink'],
                                iosLinkKey: configdata.containsKey('iosLink'),
                                playLinkKey: configdata.containsKey('playlink'),
                              );
                            } else {
                              return (widget.checkAuth == null ||
                                      widget.checkAuth == '')
                                  ?AppTypeScreen()
                                  : widget.userRole == 'teacher'
                                      // ? HomePageView()
                                      ?BottomNavigation(
                                          tabIndexId: 0,
                                        )
                                  : StudentCard();
                            }
                          } else {
                            //sssssss
                            // Handle the case where snapshot has no data
                            print('No data in snapshot');
                            return Container(
                                height: 10,
                                child:
                                    Center(child: CircularProgressIndicator()));
                          }
                        } else {
                          // Handle the case where connection state is not done yet
                          return Container(
                              height: 10,
                              child:
                                  Center(child: CircularProgressIndicator()));
                        }
                      },
                    ),

                    //  (widget.checkAuth == null || widget.checkAuth == '')
                    //     ? AppTypeScreen()
                    //     : widget.userRole == 'teacher'
                    //         ? HomePageView()
                    //         : StudentCard(),
                    splashTransition: SplashTransition.scaleTransition,
                    backgroundColor: Colors.transparent,
                  ),
                  Positioned(
                    bottom: 10,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Copyright © $currentYear Nxtschool Tech Private Limited",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 9.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          " • All Rights Reserved",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

class CustomPageTransitionBuilder extends PageTransitionsBuilder {
  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final offsetTween = Tween(begin: Offset(1.0, 0.0), end: Offset.zero);
    final fadeTween = Tween(begin: 0.0, end: 1.0);

    // Apply easing curves for smoother transitions
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeInOut, // You can experiment with other curves
    );

    return SlideTransition(
      position: curvedAnimation.drive(offsetTween),
      child: FadeTransition(
        opacity: curvedAnimation.drive(fadeTween),
        child: child,
      ),
    );
  }
}

void onDidReceiveLocalNotification(
    int? id, String? title, String? body, String? payload) {}
