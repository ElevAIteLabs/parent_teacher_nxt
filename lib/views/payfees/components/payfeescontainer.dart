import 'dart:io';

import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:image_picker/image_picker.dart';

import 'package:provider/provider.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:get/get.dart';

import '../../../globalWidgets/customTextFiled.dart';
import '../../../providers/parentProvider.dart';

class PayFeesContainer extends StatefulWidget {
  PayFeesContainer({
    Key? key,
    this.studntDetails,
  }) : super(key: key);
  final studntDetails;

  @override
  State<PayFeesContainer> createState() => _PayFeesContainerState();
}

class _PayFeesContainerState extends State<PayFeesContainer> {
  var tabindex;
  final _formKey = new GlobalKey<FormState>();
  bool isLoading = false;
  var types;
  var paymentvalue;
  var paymentType;
  List<String> _paymentList = [
    'Online Payment',
    'Offline payment',
    'Net Banking'
  ];
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _remarksController = TextEditingController();
  bool isdropdownOpwn = false;
  bool isvariant = false;
  var selectedValue;

  var feeRes;
  var feeResNok;
  var feeDetils;
  fetchFeeDetails() async {
    feeRes = await UserAPI()
        .getFeeDetails(context, widget.studntDetails['student_id'].toString());
    if (feeRes['status'] == 'OK') {
      setState(() {
        feeDetils = feeRes['details'];
      });
    } else {
      setState(() {
        feeResNok = feeRes['status'];
      });
    }
  }

  var feeType;
  var site;
  List<String> feeTypeName = [];
  List<String> feeTypeID = [];

  fetchFeeModuleDetails() async {
    var res = await UserAPI().getFeeTypeDetails(
        context, widget.studntDetails['student_id'].toString());
    print(res);
    if (res != null && res['status'] == 'OK') {
      for (var i = 0; i < res['details'].length; i++) {
        setState(() {
          feeTypeName.add(res['details'][i]['title']);
          feeTypeID.add(res['details'][i]['id'].toString());
          print('siteName>>>>>>>>>>>>>>>>');
          print(feeTypeName);
          print('feeTypeID');
          print(feeTypeID);
          print('feeTypeID');
          print(res['details'][i]['title']);
        });
      }
    }
  }

  var payFeeRes;
  var feeAmount;
  var payFeeId;
  var resNok;

  var razorpayRes;
  var razorpayKeysNOK;
  var razorpayKeys;
  fetchRazorpayKeys() async {
    razorpayRes = await UserAPI().getRazorpayKeys(context, "");
    if (razorpayRes['status'] == 'OK') {
      setState(() {
        razorpayKeys = razorpayRes['details'];
      });
    } else {
      setState(() {
        razorpayKeysNOK = razorpayRes['status'];
      });
    }
  }

  @override
  void initState() {
    fetchFeeDetails();
    fetchFeeModuleDetails();
    super.initState();
    fetchRazorpayKeys();
  }

  bool kycLoading = true;
  bool _profileLoader = true;
  final picker = ImagePicker();
  var feesRecipt;
  Future getImage(String type) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var pickedFile;
    if (type == 'camera') {
      pickedFile = await picker.pickImage(
          source: ImageSource.camera,
          maxHeight: 480,
          maxWidth: 640,
          imageQuality: 50);
    } else if (type == 'gallery') {
      pickedFile = await picker.pickImage(
          source: ImageSource.gallery,
          maxHeight: 480,
          maxWidth: 640,
          imageQuality: 50);
    }
    setState(() => kycLoading = false);
    if (pickedFile != null) {
      _profileLoader = false;
      print('isLoading start');
      File _file = File(pickedFile.path);
      print(_file.lengthSync());
      setState(() => kycLoading = false);
      String imageName = pickedFile.path;
      print("imageName" + imageName);
      String url;
      setState(() => kycLoading = false);
      FirebaseStorage storage = FirebaseStorage.instance;
      Reference ref =
          storage.ref().child("$imageName" + DateTime.now().toString());
      print('print(ref);');
      print(ref);
      setState(() => kycLoading = false);
      UploadTask uploadTask = ref.putFile(_file);
      print(uploadTask);
      uploadTask.then((res) async {
        url = await res.ref.getDownloadURL();
        setState(() => kycLoading = true);
        print(url);
        setState(() {
          _profileLoader = false;
          feesRecipt = feesRecipt;
          feesRecipt = url;
          print(feesRecipt);
          prefs.setString('feesRecipt', feesRecipt.toString());
          _profileLoader = true;
        });
        print('loading ended');
      });
    }
  }

  Widget build(BuildContext context) {
    ParentProvider _data = Provider.of<ParentProvider>(context);

    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                children: [
                  SizedBox(
                    height: 5.h,
                  ),
                  feeDetils == null
                      ? feeResNok != 'NOK'
                          ? Align(
                              alignment: Alignment.center,
                              child: CircularProgressIndicator(
                                color: tPrimaryColor,
                              ),
                            )
                          : Align(
                              alignment: Alignment.center,
                              child: Text('No Fee details found'),
                            )
                      : Row(
                          children: [
                            Container(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(left: 2.w),
                                    child: Text(
                                      'Total fees',
                                      style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 9.sp : 12.sp,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 0.8.h,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(left: 2.w),
                                    child: Text(
                                      currencySymbol +
                                          feeDetils['total_fee'].toString(),
                                      style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 9.sp : 13.sp,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 0.6.h,
                                  ),
                                  Container(
                                    color: tBlack,
                                    height: 2,
                                    width: 40.w,
                                  ),
                                  SizedBox(height: 0.4.h)
                                ],
                              ),
                            ),
                            Spacer(),
                            Container(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(left: 2.w),
                                    child: Text(
                                      'Balance fees',
                                      style: TextStyle(
                                          color: tBlack,
                                          fontSize:
                                              isTab(context) ? 9.sp : 12.sp,
                                          fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 0.8.h,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(left: 2.w),
                                    child: Text(
                                      currencySymbol +
                                          feeDetils['balance'].toString(),
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize:
                                              isTab(context) ? 9.sp : 13.sp,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 0.6.h,
                                  ),
                                  Container(
                                    color: tBlack,
                                    height: 2,
                                    width: 40.w,
                                  ),
                                  SizedBox(height: 0.4.h)
                                ],
                              ),
                            )
                          ],
                        ),
                  SizedBox(
                    height: 4.h,
                  ),
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                      decoration: BoxDecoration(
                          color: tWhite,
                          boxShadow: [tBoxShadow],
                          borderRadius: BorderRadius.circular(8)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              "Fee type",
                              style: TextStyle(
                                  fontSize: isTab(context) ? 10.sp : 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: tGray),
                            ),
                          ),
                          CustomTextFormField(
                            style: TextStyle(
                                color: tBlack,
                                fontWeight: FontWeight.w600,
                                fontSize: isTab(context) ? 10.sp : 12.sp),
                            // controllers: _userSelectOcupationController,
                            suffixIcon: DropdownButtonHideUnderline(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: DropdownButton2<String>(
                                  // offset: Offset(0, 8),
                                  isExpanded: true,
                                  value: feeType,
                                  items: feeTypeName.map((String value) {
                                    return new DropdownMenuItem<String>(
                                      value: value,
                                      child: new Text(value),
                                    );
                                  }).toList(),
                                  // items.map(buildMenuItem).toList(),
                                  onChanged: (value) async {
                                    setState(() {
                                      feeType = value as String;
                                      types = feeType;
                                      print(feeType);
                                      var Id = feeTypeName.indexOf(feeType);
                                      print(Id);
                                      site = feeTypeID[Id];
                                      print('site>>>>>>>>>>>>>>');
                                      print(site);

                                      // fetchFeePaymentMode();
                                    });
                                    payFeeRes = await _data.feePaymentMode(
                                        context,
                                        widget.studntDetails['student_id']
                                            .toString(),
                                        site.toString());
                                    if (payFeeRes != null &&
                                        payFeeRes['status'] == 'OK') {
                                      setState(() {
                                        feeAmount =
                                            payFeeRes['pay_fee'].toString();
                                        payFeeId =
                                            payFeeRes['pay_fees_id'].toString();
                                      });
                                    } else {
                                      setState(() {
                                        resNok = payFeeRes['status'];
                                      });
                                    }
                                  },
                                  onMenuStateChange: (value) {
                                    setState(() {
                                      isdropdownOpwn = value;
                                    });
                                  },
                                  dropdownStyleData: DropdownStyleData(
                                      decoration: BoxDecoration(
                                          color: tWhite,
                                          borderRadius:
                                              BorderRadius.circular(10))),
                                  // icon: Icon(
                                  //     isdropdownOpwn
                                  //         ? Icons.keyboard_arrow_up
                                  //         : Icons.keyboard_arrow_down,
                                  //     color: tBlack,
                                  //     size: 35),

                                  hint: Text(
                                    'Fee type',
                                    style: TextStyle(
                                      color: tGray,
                                      fontSize: isTab(context) ? 13.sp : 16,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: tBlack,
                                      fontSize: isTab(context) ? 10.sp : 13.sp),
                                ),
                              ),
                            ),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 20),
                          ),
                          SizedBox(
                            height: 1.5.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              "Payment mode",
                              style: TextStyle(
                                  fontSize: isTab(context) ? 10.sp : 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: tGray),
                            ),
                          ),
                          CustomTextFormField(
                            style: TextStyle(
                                color: tBlack,
                                fontWeight: FontWeight.w600,
                                fontSize: isTab(context) ? 10.sp : 12.sp),
                            // controllers: _userSelectOcupationController,
                            suffixIcon: DropdownButtonHideUnderline(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: DropdownButton2<String>(
                                  // offset: Offset(0, 8),
                                  isExpanded: true,
                                  value: paymentvalue,
                                  items: _paymentList.map((String value) {
                                    return new DropdownMenuItem<String>(
                                      value: value,
                                      child: Expanded(
                                          child: new Text(
                                        value.tr,
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 2,
                                      )),
                                    );
                                  }).toList(),
                                  // items.map(buildMenuItem).toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      paymentvalue = value as String;

                                      if (paymentvalue == 'Online Payment') {
                                        setState(() {
                                          paymentType =
                                              payment_mode_online.toString();
                                          print(paymentType);
                                        });
                                      } else if (paymentvalue ==
                                          'Offline payment') {
                                        setState(() {
                                          paymentType =
                                              payment_mode_offline.toString();
                                          print(paymentType);
                                        });
                                      } else {
                                        setState(() {
                                          paymentType = payment_mode_net_banking
                                              .toString();
                                          print(paymentType);
                                        });
                                      }
                                    });
                                  },
                                  dropdownStyleData: DropdownStyleData(
                                      decoration: BoxDecoration(
                                          color: tWhite,
                                          borderRadius:
                                              BorderRadius.circular(10))),
                                  // icon: paymentvalue == _paymentList
                                  //     ? Icon(
                                  //         Icons.keyboard_arrow_down,
                                  //         color: tBlack,
                                  //         size: 35,
                                  //       )
                                  //     : Icon(Icons.keyboard_arrow_down,
                                  //         color: tBlack, size: 35),

                                  hint: Text(
                                    'Payment mode',
                                    style: TextStyle(
                                      color: tGray,
                                      fontSize: isTab(context) ? 13.sp : 16,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: tBlack,
                                      fontSize: isTab(context) ? 10.sp : 13.sp),
                                ),
                              ),
                            ),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 20),
                          ),
                          SizedBox(
                            height: 1.5.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              "Remarks",
                              style: TextStyle(
                                  fontSize: isTab(context) ? 10.sp : 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: tGray),
                            ),
                          ),
                          SizedBox(
                            height: 1.5.h,
                          ),
                          CustomTextFormField(
                            style: TextStyle(
                                color: tBlack,
                                fontWeight: FontWeight.w600,
                                fontSize: isTab(context) ? 10.sp : 12.sp),
                            controllers: _remarksController,
                            hinttext: 'Enter Remarks',
                          ),
                          SizedBox(
                            height: 1.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              "Amount",
                              style: TextStyle(
                                  fontSize: isTab(context) ? 10.sp : 12.sp,
                                  fontWeight: FontWeight.w400,
                                  color: tGray),
                            ),
                          ),
                          SizedBox(
                            height: 1.5.h,
                          ),
                          CustomTextFormField(
                            keyboardtype: TextInputType.number,
                            controllers: _amountController
                              // ignore: unnecessary_null_comparison
                              ..text = _data.feeAmount != null
                                  ? _data.feeAmount.toString()
                                  : feeAmount.toString(),
                            validators: (value) {
                              if (value!.isEmpty) {
                                return "Amount can't be empty";
                              } else if (value.length != 1 &&
                                  value.length < 1) {
                                return 'Amount must be 10 digits';
                              } else {
                                return null;
                              }
                            },
                            style: TextStyle(
                                color: tBlack,
                                fontWeight: FontWeight.w600,
                                fontSize: isTab(context) ? 10.sp : 12.sp),
                            hinttext: 'Enter Amount',
                            prefixicon: Padding(
                              padding: EdgeInsets.only(top: 12, left: 10),
                              child: Text(
                                currencySymbol,
                                style: TextStyle(
                                    color: tBlack,
                                    fontSize: isTab(context) ? 9.sp : 12.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            hintStyle: TextStyle(
                                color: tBlack,
                                fontSize: isTab(context) ? 9.sp : 12.sp,
                                fontWeight: FontWeight.w400),
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          paymentvalue == 'Offline payment'
                              ? Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Upload recipt/screenshot",
                                      style: TextStyle(
                                          fontSize:
                                              isTab(context) ? 10.sp : 12.sp,
                                          fontWeight: FontWeight.w400,
                                          color: tBlack),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        print('object');
                                        showModalBottomSheet(

                                            // context: context,
                                            //  builder: builder)
                                            // showBarModalBottomSheet(
                                            //     expand: false,
                                            context: context,
                                            backgroundColor: Colors.transparent,
                                            builder: (context) => Container(
                                                height: isMobile(context)
                                                    ? 150
                                                    : 30.w,
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 60,
                                                      top: 30,
                                                      right: 60),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () async {
                                                              // Estu.getImage('gallery');
                                                              getImage(
                                                                  'camera');
                                                              Navigator.pop(
                                                                  context);
                                                            },
                                                            child: Column(
                                                              children: [
                                                                Image.asset(
                                                                  "assets/images/Camera.png",
                                                                  scale: isTab(
                                                                          context)
                                                                      ? 3
                                                                      : 5,
                                                                ),
                                                                SizedBox(
                                                                  height:
                                                                      tDefaultPadding,
                                                                ),
                                                                Text("Camera")
                                                              ],
                                                            ),
                                                          ),
                                                          GestureDetector(
                                                            onTap: () async {
                                                              getImage(
                                                                  'gallery');
                                                              Navigator.pop(
                                                                  context);
                                                            },
                                                            child: Column(
                                                              children: [
                                                                Image.asset(
                                                                  "assets/images/imageUpload.png",
                                                                  scale: isTab(
                                                                          context)
                                                                      ? 3
                                                                      : 5,
                                                                ),
                                                                SizedBox(
                                                                  height:
                                                                      tDefaultPadding,
                                                                ),
                                                                Text("Gallery")
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                )));
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border:
                                                Border.all(color: tTextBlue)),
                                        child: Text(
                                            feesRecipt != null
                                                ? 'Reupload'
                                                : 'Upload',
                                            style: TextStyle(
                                                fontSize: isTab(context)
                                                    ? 10.sp
                                                    : 12.sp,
                                                fontWeight: FontWeight.w400,
                                                color: tTextBlue)),
                                      ),
                                    ),
                                  ],
                                )
                              : Container(),
                          paymentvalue == 'Offline payment'
                              ? Divider(
                                  color: tGray,
                                )
                              : Container(),
                          paymentvalue == 'Offline payment' &&
                                  feesRecipt != null
                              ? Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(color: tWhite, width: 3),
                                    borderRadius: BorderRadius.circular(80),
                                  ),
                                  height: 40.h,
                                  width:
                                      MediaQuery.of(context).size.width / 0.5,
                                  child: _profileLoader
                                      ? Center(
                                          child: Image.network(
                                          feesRecipt,
                                          fit: BoxFit.cover,
                                        ))
                                      : SpinKitThreeBounce(
                                          color: tPrimaryColor,
                                          size: 20.0,
                                        ),
                                )
                              : Container()
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            // int.parse(_data.feeAmount) <= 0
            //     ? Container()
            //     : Padding(
            //         padding: const EdgeInsets.symmetric(horizontal: 25),
            //         child: Button(
            //             borderSide: BorderSide(
            //               color: tPrimaryColor,
            //             ),
            //             color: tPrimaryColor,
            //             textcolor: tWhite,
            //             bottonText: 'Pay Now',
            //             onTap: paymentType == payment_mode_online.toString()
            //                 ? (startLoading, stopLoading, btnState) async {
            //                     if (paymentType != null) {
            //                       startLoading();
            //                       if (_formKey.currentState!.validate()) {
            //                         var remarks = _remarksController.text;
            //                         isLoading = true;
            //                         var amount = _amountController.text;

            //                         var res = await UserAPI().getRazarpayOrder(
            //                           context,
            //                           amount.toString(),
            //                           _data.payFeeId.toString(),
            //                           widget.studntDetails['student_id']
            //                               .toString(),
            //                           // remarks,
            //                           paymentType.toString(),
            //                           // feesRecipt == null
            //                           //     ? ''
            //                           //     : feesRecipt.toString(),
            //                         );
            //                         if (res != null && res['status'] == 'OK') {
            //                           print('objectttttttttttttttttt');
            //                           setState(() {
            //                             _data.clearPayMentValues();
            //                             _data.clearPayMentId();
            //                           });
            //                           Razorpay razorpay = Razorpay();
            //                           var options = {
            //                             'key': 'rzp_test_rtZuY5eo4NfoZF',
            //                             //  'rzp_test_a9H3kNxPc0V1n5',

            //                             'amount':
            //                                 res['details']['amount'] / 100,
            //                             'order_id': res['details']['id'],
            //                             'name': 'School Management App',
            //                             'description': '',
            //                             'send_sms_hash': true,
            //                             'external': {
            //                               'wallets': ['paytm']
            //                             }
            //                           };
            //                           razorpay.on(Razorpay.EVENT_PAYMENT_ERROR,
            //                               handlePaymentErrorResponse);
            //                           razorpay.on(
            //                               Razorpay.EVENT_PAYMENT_SUCCESS,
            //                               handlePaymentSuccessResponse);
            //                           razorpay.on(
            //                               Razorpay.EVENT_EXTERNAL_WALLET,
            //                               handleExternalWalletSelected);
            //                           razorpay.open(options);
            //                         } else {
            //                           Estu.createAlert(context, 'Oops',
            //                               res['error'].toString());
            //                         }
            //                       }
            //                     } else {
            //                       ScaffoldMessenger.of(context)
            //                           .showSnackBar(SnackBar(
            //                         content: Text('Select Payment Mode'),
            //                       ));
            //                       stopLoading();
            //                     }

            //                     stopLoading();
            //                   }
            //                 : (startLoading, stopLoading, btnState) async {
            //                     if (paymentType != null) {
            //                       setState(() {
            //                         tabindex = 1;
            //                       });
            //                       startLoading();
            //                       if (_formKey.currentState!.validate()) {
            //                         var remarks = _remarksController.text;
            //                         isLoading = true;
            //                         var amount = _amountController.text;
            //                         var res = await UserAPI().getRazarpayOrder(
            //                           context,
            //                           amount.toString(),
            //                           _data.payFeeId.toString(),
            //                           widget.studntDetails['student_id']
            //                               .toString(),
            //                           // remarks,
            //                           paymentType.toString(),
            //                           //   feesRecipt == null
            //                           //       ? ''
            //                           //       : feesRecipt.toString(),
            //                         );
            //                         if (res != null && res['status'] == 'OK') {
            //                           setState(() {
            //                             _data.clearPayMentValues();
            //                             _data.clearPayMentId();
            //                           });
            //                           Estu.forceNavigateTo(
            //                               context,
            //                               PaymentDone(
            //                                   payment: res['details'],
            //                                   studntDetails:
            //                                       widget.studntDetails));
            //                         } else {
            //                           Estu.createAlert(context, 'Oops',
            //                               res['error'].toString());
            //                         }
            //                       }
            //                     } else {
            //                       ScaffoldMessenger.of(context)
            //                           .showSnackBar(SnackBar(
            //                         content: Text('Select Payment Mode'),
            //                       ));
            //                       stopLoading();
            //                     }

            //                     stopLoading();
            //                   }),
            //       ),

            SizedBox(
              height: 3.h,
            )
          ],
        ),
      ),
    );
  }

//   Future<void> handlePaymentSuccessResponse(
//       PaymentSuccessResponse response) async {
//     setState(() {
//       isLoading = true;
//     });
//     /*
//     * Payment Success Response contains three values:
//     * 1. Order ID
//     * 2. Payment ID
//     * 3. Signature
//     * */

//     debugPrint('response.paymentId: ${response.paymentId}');
//     var paymentStatus = await UserAPI().getParentPayNow(
//       context,
//       response.paymentId.toString(),
//       response.orderId.toString(),
//     );
//     print(paymentStatus);
//     if (paymentStatus != null && paymentStatus['status'] == 'OK') {
//       setState(() {
//         isLoading = false;
//       });

//       Estu.forceNavigateTo(
//           context,
//           PaymentDone(
//               payment: paymentStatus['details'],
//               studntDetails: widget.studntDetails));
//     } else {
//       Estu.createAlert(context, "Oops", paymentStatus['error'].toString());
//     }
//   }

//   void handleExternalWalletSelected(ExternalWalletResponse response) {
//     print('External Wallet Selected');
//     Estu.createAlert(context, "error", "External Wallet Selected");
//   }

//   void handlePaymentErrorResponse(PaymentFailureResponse response) {
//     print('Payment Faied');
//     Estu.createAlert(context, "error", "Payment Failed");
//   }
}
