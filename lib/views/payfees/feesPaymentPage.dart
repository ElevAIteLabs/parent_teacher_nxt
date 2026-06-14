// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:NXT_School_managment_teacher_parent/views/payfees/components/feepaymenthistory.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/components/pay_fees_container_widget.dart';
// import 'package:NXT_School_managment_teacher_parent/views/payfees/payFeeTab/payFeeLIst.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/components/payment_tabs.dart';
// import 'package:NXT_School_managment_teacher_parent/views/studentcard/studentcard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../constants/constants.dart';
import '../../constants/imageConstant.dart';
import '../../providers/parentProvider.dart';
import '../../responsive.dart';
import '../bottomNavigationParent.dart';
// import '../homePage/homePage.dart';
// import 'components/feesDetails.dart';
// import 'components/payfeescontainer.dart';

class FeesPaymentPage extends StatefulWidget {
  FeesPaymentPage({Key? key, this.studntDetails, this.tabindex})
      : super(key: key);
  final studntDetails;
  var tabindex;

  @override
  State<FeesPaymentPage> createState() => _FeesPaymentPageState();
}

class _FeesPaymentPageState extends State<FeesPaymentPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  var feedetails = {};

  void checkBottomIndex() {
    setState(() {
      widget.tabindex = widget.tabindex != null ? widget.tabindex : 0;
      print('widget.tabindex.toString()');
      print(widget.tabindex.toString());
    });
  }

  getFeeDetailsData() async {
    var res = await UserAPI()
        .getFeeDetails(context, widget.studntDetails['student_id'].toString());
    log('message' + res.toString());
    if (res['status'] == 'OK') {
      setState(() {
        feedetails = res;
      });
    }
    print('Student Details' + widget.studntDetails['student_id'].toString());
  }

  void initState() {
    checkBottomIndex();
    getFeeDetailsData();
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  var tabindex;
  Widget build(BuildContext context) {
    ParentProvider _data = Provider.of<ParentProvider>(context);
    return WillPopScope(
      onWillPop: () {
        setState(() {
          _data.clearPayMentValues();
          _data.clearPayMentId();
        });
        return Estu.forceNavigateTo(
            context,
            BottomNavigationParent(
              tabIndexId: 0,
              studntDetails: widget.studntDetails,
            ));
      },
      child: Scaffold(
          appBar:
              // globalAppBar(context, "fees_payment".tr),
              AppBar(
            leading: GestureDetector(
              onTap: () {
                Estu.forceNavigateTo(
                    context,
                    BottomNavigationParent(
                      tabIndexId: 0,
                      studntDetails: widget.studntDetails,
                    ));
              },
              child: Container(
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Image.asset(
                    Images.ARROWLEFT,
                    color: tPrimaryColor,
                    scale: 4,
                  )),
            ),
            automaticallyImplyLeading: false,
            backgroundColor: tWhite,
            title: Text(
              'fees_payment'.tr,
              style: GoogleFonts.nunito(
                color: tBlack,
                fontSize: isTab(context) ? 10.sp : 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            centerTitle: true,
          ),
          body: Column(
            children: [
              SizedBox(height: isTab(context) ? 1.h : 1.h),
              feedetails.isEmpty
                  ? Shimmer.fromColors(
                    
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        margin: EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 12.0),
                        width: double.infinity,
                        height: 15.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    )
                  : PayFeesContainerWidget(
                      onlineEnabled: feedetails['details']
                          ['online_payment_enabled'],
                      studentDetails: widget.studntDetails,
                      balance: feedetails['details']['balance'],
                      dueDate: "20th April,2023",
                      totalFee: feedetails['details']['total_fee'],
                      paidFee: feedetails['details']['paid_fee'] != "" ||
                              feedetails['details']['paid_fee'] != null
                          ? feedetails['details']['paid_fee']
                          : '0',
                    ),
              SizedBox(height: isTab(context) ? 1.h : 1.h),
              Expanded(
                child: PaymentTableWidget(
                  studentDetails: widget.studntDetails,
                ),
              ),
            ],
          )),
    );
  }
}
