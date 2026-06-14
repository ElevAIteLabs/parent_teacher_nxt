import 'package:flutter/material.dart';

const tDefaultPadding = 20.0;

const tPrimaryColor = Color(0XFF14549B);
const tBackgraundColor = Color(0XFFF5F5F5);
const tSecondaryColor = Color(0XFF1E365B);
const tLightGray = Color(0XFFDDDDDD);
const tWhite = Color(0XFFFFFFFF);
const tGreen = Color(0XFF05967E);
const tOrange = Color(0XFFFF5C32);
const tLightOrange = Color(0XFFF3981C);
const tViolet = Color(0XFF812AC5);
const tGreen2 = Color(0XFF3BA120);
const tSecondaryGreen = Color(0xFF0CC90C);
const tBlue = Color(0XFF0873D4);
const tlightGreen2 = Color(0xFF24843A);
const tredcolor = Color(0XFFFF0000);
const tGray = Color(0XFF757575);
const tblue = Color(0XFF1355FF);
const tPrimaryGray = Color(0xFF606773);
const tSecondaryGary = Color(0XFFE5E5E5);
const tBackground = Color(0XFFF5F5F5);
const tBlack = Color(0XFF000000);
const tTextBlue = Color(0xFF407BFF);
const tBrown = Color(0xFFBE9E2C);
const tYellow = Color(0XFFF57C00);
const tPink = Color(0XFFEC13FF);
const tDivider = Color(0XFFE1E1E1);
const tlightGray = Color(0XFFC4C4C4);
const kTileHeight = 50.0;
const inProgressColor = Colors.black87;
const todoColor = Color(0xffd1d2d7);
const tGreen3 = Color(0xFF24843A);
const tBrown2 = Color.fromARGB(255, 110, 78, 78);

enum Pages {
  DeliveryTime,
  AddAddress,
  Summary,
}

//rrezerpaykeys
const tutorixRezorpayLiveKey = 'rzp_live_21Ceegw2ZY4XdL';
const tutorixRezorpayTestKey = 'rzp_test_1Q6qxPR6gDDEZy';
const LinearGradient tGradient = LinearGradient(
  colors: [
    Color(0xFF1E0B5B),
    Color(0xFF700867),
  ],
  stops: [0.0, 1.0],
  begin: Alignment(
    0.97,
    -0.25,
  ),
  end: Alignment(
    -0.97,
    0.25,
  ),
);
const LinearGradient tSecondaryGradient = LinearGradient(
  colors: [
    Color.fromRGBO(112, 8, 103, 0.7),
    Color.fromRGBO(30, 11, 91, 0.7),
  ],
  stops: [0.0, 1.0],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
const LinearGradient tWhiteGradient = LinearGradient(
  colors: [
    Color.fromRGBO(255, 255, 255, 0.2),
    Color.fromRGBO(255, 255, 255, 0.9),
  ],
  stops: [0.0, 1.0],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);
const LinearGradient tLightGradient = LinearGradient(
  colors: [
    Color.fromRGBO(112, 8, 103, 0.3),
    Color.fromRGBO(30, 11, 91, 0.3),
  ],
  stops: [0.0, 1.0],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);
const tButtonBoxShadow = BoxShadow(
  color: Color.fromARGB(102, 48, 75, 210),
  offset: const Offset(0, 2),
  blurRadius: 4,
  spreadRadius: 0,
);
const tBoxShadow = BoxShadow(
  color: Color(0x1e000000),
  blurRadius: 6,
  offset: Offset(0, 1),
);
const tCardShadow = BoxShadow(
  color: Color(0x26000000),
  blurRadius: 4,
  offset: Offset(0, 1),
  spreadRadius: 0,
);
const tContainerShadow = BoxShadow(
  color: Color.fromRGBO(0, 0, 0, 0.1),
  blurRadius: 7,
  offset: Offset(0, 2),
  spreadRadius: 0,
);
const tTabShadow = BoxShadow(
  color: Color(0x66111111),
  blurRadius: 3,
  offset: Offset(0, 1),
  spreadRadius: 0,
);
const mapKey = 'AIzaSyA2ejzT7rnz6u9rlyvaEt1fT46539yDjNA';
const TAWAK_LINK = 'https://tawk.to/estudent';
const currencySymbol = '₹ ';
const STATUS_DRIVE_MODE = 1;
const STATUS_PARKING = 2;
const status_direction_school = 1;
const status_direction_from_school = 2;

const student_status_picked = 1;
const student_status_reached = 2;
const student_status_left = 3;
const student_status_dropped = 4;

//bus tracking
const STATUS_REACH = 0;
const STATUS_REACHED = 1;
const STATUS_LEFT = 2;
const STATUS_SKIP = 3;
const STATUS_COMPLETED = 4;
const STATUS_NEXT_STOP = 5;

//Payment Mode

const payment_mode_online = 1;
const payment_mode_offline = 2;
const payment_mode_net_banking = 3;

//
const status_failed = 2;
const status_success = 1;
const status_pending = 3;

//Leave Report status constants
const STATUS_ACCEPTED = 1;
const STATUS_REJECT = 2;
const STATUS_PENDING = 3;
//  Attendance
const STATUS_PRESENT = 1;
const STATUS_ABSENT = 2;

const STATUS_COMPLETED_MARK = 1;
const STATUS_PENDING_MARK = 2;

// TUTOTIX CONSTANTs
const IS_FREE_TRIAL = 1;
const IS_ACTIVATION = 2;
const SUBS_ACTIVE = 1;
const SUBS_EXPIRED = 2;
const SUBS_PENDING = 3;
