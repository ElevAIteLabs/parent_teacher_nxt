import 'package:NXT_School_managment_teacher_parent/constants/teacherConstants/constants.dart';
import 'package:flutter/material.dart';
 
 
 
class ThemeProvider with ChangeNotifier {
  bool _swithValue = false;
 
  bool get swithValue => _swithValue;
  void setDayMode(value) async {
    ThemeData(
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue)
            .copyWith(background: tWhite));
    tPrimaryColor = Color(0XFFFB6E1F);
    tSecondaryColor =Colors.white;
    tBackground = Colors.white;
    tWhite = Colors.white;
    tBlack = Colors.black;
    _swithValue = value;
    // tThemePrimaryColor = Color(0XFF6B0BE4);
    // tThemeSecondaryColor = Color(0XFFFB6E1F);
    // tOrange =Color(0XFF6B0BE4);
    notifyListeners();
  }
 
  ThemeData lightTheme = ThemeData(
      colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue)
          .copyWith(background: tWhite));
  ThemeData darkTheme = ThemeData(
      iconTheme: IconThemeData(
        color: Colors.white,
      ),
      textTheme: TextTheme(
        displayLarge: TextStyle(color: Colors.white),
        displayMedium: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white),
        titleMedium: TextStyle(color: Colors.white),
      ),
      colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue)
          .copyWith(background: tBlack));
  void setNightMode(value) async {
    darkTheme;
 
    tPrimaryColor = Colors.white;
    tSecondaryColor = Color(0XFFFB6E1F);
    tWhite = Colors.black;
    tBlack = Colors.white;
    tBackground = Colors.black;
    _swithValue = value;
    notifyListeners();
  }
}