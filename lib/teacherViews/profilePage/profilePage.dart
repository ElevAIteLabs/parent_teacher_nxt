// import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
// import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
// import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:NXT_School_managment_teacher_parent/globalWidgets/button.dart';
// import 'package:NXT_School_managment_teacher_parent/globalWidgets/customTextFiled.dart';
// import 'package:NXT_School_managment_teacher_parent/globalWidgets/textFormField.dart';
// import 'package:NXT_School_managment_teacher_parent/responsive.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:sizer/sizer.dart';
// import '../../constants/constants.dart';
// import 'package:flutter/material.dart';

// import '../../globalWidgets/testFormField.dart';

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({Key? key}) : super(key: key);

//   @override
//   _ProfilePageState createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   bool _isLoading = true;
//   void displayDialog(context, title, text) => showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: Text(title),
//           content: Text(text),
//           actions: [
//             new InkWell(
//               child: new Text("Continue"),
//               onTap: () {
//                 // Get.to(MainPage());
//               },
//             ),
//           ],
//         ),
//       );
//   String? email = ' ';
//   String? username = '  ';
//   String? lastName = '  ';
//   String? fullName = '  ';
//   String? profileImage = '  ';
//   String? firstName = '  ';

//   late String authCode;
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   void validateAndSave() {
//     final FormState? form = _formKey.currentState;
//     if (form!.validate()) {
//       print('Form is valid');
//     } else {
//       print('Form is invalid');
//     }
//   }

//   final TextEditingController _emailIdController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();

//   final TextEditingController _firstNameController = TextEditingController();

//   final TextEditingController _lastNameController = TextEditingController();
//   final TextEditingController _genderController = TextEditingController();
//   final TextEditingController _addressController = TextEditingController();
//   void initState() {
//     super.initState();
//   }

//   void dispose() {
//     // Clean up the controller when the widget is disposed.

//     _emailIdController.dispose();
//     _phoneController.dispose();

//     _firstNameController.dispose();

//     _lastNameController.dispose();
//     _genderController.dispose();
//     _addressController.dispose();
//     super.dispose();
//   }

//   bool kycLoading = true;

//   String? validateEmail(String? value) {
//     String pattern =
//         r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]"
//         r"{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]"
//         r"{0,253}[a-zA-Z0-9])?)*$";
//     RegExp regex = new RegExp(pattern);
//     if (!regex.hasMatch(value!))
//       return 'Enter a valid email address';
//     else
//       return null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//        appBar: AppBar(
   

//         backgroundColor: tPrimaryColor,
//         centerTitle: true,
//         title: Text("Profile"),
//         // actions: [
//         //   Padding(
//         //       padding: EdgeInsets.all(15),
//         //       child: Image.asset("assets/icons/appbar_notification.png"))
//         // ],
//         leading: IconButton(
//             onPressed: () {
//               Estu.navigateBack(context);
//             },
//             icon: Icon(Icons.arrow_back_ios)),
//       ),
//       body: SingleChildScrollView(
//         child: Form(
//           key: _formKey,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               SizedBox(
//                 height: tDefaultPadding,
//               ),
//               Container(
//                 width: 75.w,
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Photo",
//                       style: TextStyle(
//                           fontSize: 10.sp, fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(
//                       width: isTab(context) ? 17.w : 6.w,
//                     ),
//                     Column(
//                       children: [
//                         profileImage != null
//                             ? Container(
//                                 width: 150,
//                                 height: 150.0,
//                                 decoration: new BoxDecoration(
//                                   color: tlightGray,
//                                   image: new DecorationImage(
//                                     image: AssetImage(Images.PROFILE),
//                                     fit: BoxFit.cover,
//                                   ),
//                                   borderRadius: new BorderRadius.all(
//                                       new Radius.circular(100.0)),
//                                 ),
//                               )
//                             : Center(
//                                 child: CircularProgressIndicator(
//                                   color: tPrimaryColor,
//                                 ),
//                               ),
//                         SizedBox(
//                           height: tDefaultPadding,
//                         ),
//                         // InkWell(
//                         //   onTap: () async {
//                         //     showBarModalBottomSheet(
//                         //         expand: false,
//                         //         context: context,
//                         //         backgroundColor: Colors.transparent,
//                         //         builder: (context) => Container(
//                         //             height: isMobile(context) ? 150 : 30.w,
//                         //             child: Padding(
//                         //               padding: EdgeInsets.only(
//                         //                   left: 60, top: 30, right: 60),
//                         //               child: Column(
//                         //                 mainAxisAlignment:
//                         //                     MainAxisAlignment.center,
//                         //                 children: [
//                         //                   Row(
//                         //                     mainAxisAlignment:
//                         //                         MainAxisAlignment.spaceBetween,
//                         //                     children: [
//                         //                       GestureDetector(
//                         //                         onTap: () {
//                         //                           Estu.getImage('gallery');
//                         //                           // getImage('camera');
//                         //                           Navigator.pop(context);
//                         //                         },
//                         //                         child: Column(
//                         //                           children: [
//                         //                             Image.asset(
//                         //                               "assets/images/Camera.png",
//                         //                               scale: isTab(context)
//                         //                                   ? 3
//                         //                                   : 5,
//                         //                             ),
//                         //                             SizedBox(
//                         //                               height: tDefaultPadding,
//                         //                             ),
//                         //                             Text("Camera")
//                         //                           ],
//                         //                         ),
//                         //                       ),
//                         //                       GestureDetector(
//                         //                         onTap: () {
//                         //                           Estu.getImage('camera');
//                         //                           Navigator.pop(context);
//                         //                         },
//                         //                         child: Column(
//                         //                           children: [
//                         //                             Image.asset(
//                         //                               "assets/images/imageUpload.png",
//                         //                               scale: isTab(context)
//                         //                                   ? 3
//                         //                                   : 5,
//                         //                             ),
//                         //                             SizedBox(
//                         //                               height: tDefaultPadding,
//                         //                             ),
//                         //                             Text("Gallery")
//                         //                           ],
//                         //                         ),
//                         //                       ),
//                         //                     ],
//                         //                   ),
//                         //                 ],
//                         //               ),
//                         //             )));
//                         //   },
//                         //   child: Text(
//                         //     "Upload Image",
//                         //     style: TextStyle(
//                         //         color: tPrimaryColor,
//                         //         fontSize: 10.sp,
//                         //         fontWeight: FontWeight.w700),
//                         //   ),
//                         // ),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: tDefaultPadding,
//               ),
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Full Name",
//                       style: GoogleFonts.nunito(
//                           color: tBlack,
//                           fontSize: isTab(context) ? 9.sp : 13.sp,
//                           fontWeight: FontWeight.w600),
//                     ),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     CustomTextFormField1(
//                         validators: (value) {},
//                         hinttext: 'First Name',
//                         hintStyle: TextStyle(fontSize: 10.sp),
//                         controllers: _firstNameController),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     Text(
//                       "Last Name",
//                       style: GoogleFonts.nunito(
//                           color: tBlack,
//                           fontSize: isTab(context) ? 9.sp : 13.sp,
//                           fontWeight: FontWeight.w600),
//                     ),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     CustomTextFormField1(
//                         validators: (value) {},
//                         hinttext: 'Last Name',
//                         controllers: _lastNameController),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     Text(
//                       "Phone Number",
//                       style: GoogleFonts.nunito(
//                           color: tBlack,
//                           fontSize: isTab(context) ? 9.sp : 13.sp,
//                           fontWeight: FontWeight.w600),
//                     ),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     CustomTextFormField1(
//                         validators: (value) {},
//                         hinttext: 'Phone number',
//                         controllers: _phoneController),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     Text(
//                       "Gender",
//                       style: GoogleFonts.nunito(
//                           color: tBlack,
//                           fontSize: isTab(context) ? 9.sp : 13.sp,
//                           fontWeight: FontWeight.w600),
//                     ),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     CustomTextFormField1(
//                         validators: (value) {},
//                         hinttext: 'Gender',
//                         controllers: _genderController),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     Text(
//                       "Mail Id",
//                       style: GoogleFonts.nunito(
//                           color: tBlack,
//                           fontSize: isTab(context) ? 9.sp : 13.sp,
//                           fontWeight: FontWeight.w600),
//                     ),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     CustomTextFormField1(
//                         validators: (value) {
//                           String? pattern =
//                               r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
//                           RegExp regex = new RegExp(pattern);
//                           if (!(regex.hasMatch(value!))) return "Invalid Email";
//                         },
//                         hinttext: 'Enter Your Email Id',
//                         controllers: _emailIdController),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     Text(
//                       "Address",
//                       style: GoogleFonts.nunito(
//                           color: tBlack,
//                           fontSize: isTab(context) ? 9.sp : 13.sp,
//                           fontWeight: FontWeight.w600),
//                     ),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                     CustomTextFormField1(
//                         validators: (value) {},
//                         hinttext: 'Address',
//                         controllers: _addressController),
//                     SizedBox(
//                       height: 1.h,
//                       // height: tDefaultPadding,
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: tDefaultPadding,
//               ),
//               _isLoading
//                   ? Padding(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: tDefaultPadding / 1.4),
//                       child: Button(
//                           borderSide: BorderSide(
//                             color: tPrimaryColor,
//                           ),
//                           color: tPrimaryColor,
//                           textcolor: tWhite,
//                           bottonText: 'Submit',
//                           onTap: (startLoading, stopLoading, btnState) async {
//                             if (_formKey.currentState!.validate()) {
//                               startLoading();
//                               Map<String, String> params = {
//                                 'User[username]': _firstNameController.text,
//                                 'User[email]': _emailIdController.text,
//                                 'User[gender]': _genderController.text,
//                                 'User[address]': _addressController.text,
//                                 'User[profile_image]':
//                                     'https://voyager.postman.com/logo/postman-logo-icon-orange.svg'
//                               };
//                               var response = await UserAPI()
//                                   .updateProfile(context, params);
//                               print(response);
//                               if (response != null &&
//                                   response["status"] == "OK") {
//                                 print("response sucess");
//                                 Estu.createAlert(context, 'Sucess',
//                                     'Data saved sucessfully');
//                                 stopLoading();
//                               } else {
//                                 print("response null");
//                                 stopLoading();
//                               }
//                               stopLoading();
//                             }
//                           }),
//                     )
//                   : Center(
//                       child: CircularProgressIndicator(),
//                     ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
