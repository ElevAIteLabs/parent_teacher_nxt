import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/payFeeTab/payFeeLIst.dart';
import 'package:NXT_School_managment_teacher_parent/views/payfees/payFeeHistoryTab/payFeeHistoryList.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class PaymentTableWidget extends StatefulWidget {
  const PaymentTableWidget({Key? key, this.studentDetails}) : super(key: key);

  final studentDetails;

  @override
  State<PaymentTableWidget> createState() => _PaymentTableWidgetState();
}

class _PaymentTableWidgetState extends State<PaymentTableWidget>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  int tabindex = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Column(
        children: [
          Card(
            child: Container(
              decoration: BoxDecoration(color: tWhite, boxShadow: [tBoxShadow]),
              child: TabBar(
                indicatorColor: tPrimaryColor,
                indicatorSize: TabBarIndicatorSize.tab,
                controller: _tabController,
                labelColor: tWhite,
                // indicatorPadding: EdgeInsets.symmetric(horizontal: 5),
                indicator: BoxDecoration(
                  color: tWhite,
                  boxShadow: [tBoxShadow],
                  border: Border(
                    bottom: BorderSide(color: tPrimaryColor, width: 3.0),
                  ),
                ),
                indicatorWeight: 1.h,
                labelStyle: TextStyle(
                    color: tPrimaryColor,
                    fontSize: isTab(context) ? 9.sp : 12.sp,
                    fontWeight: FontWeight.w800),
                unselectedLabelStyle: TextStyle(
                    color: tBlack,
                    fontSize: isTab(context) ? 9.sp : 12.sp,
                    fontWeight: FontWeight.w600),
                onTap: (index) {
                  setState(() {
                    tabindex = index;
                  });
                  print(tabindex.toString());
                },

                tabs: [
                  Center(
                    child: Tab(
                      child: Text(
                        'fee'.tr,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.nunito(
                            color: tabindex == 0 ? tPrimaryColor : tBlack,
                            fontSize: isTab(context) ? 10.sp : 14.sp,
                            fontWeight: tabindex == 0
                                ? FontWeight.w700
                                : FontWeight.w600),
                      ),
                    ),
                  ),
                  Center(
                    child: Tab(
                      child: Text(
                        'fee_history'.tr,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.nunito(
                            color: tabindex == 1 ? tPrimaryColor : tBlack,
                            fontSize: isTab(context) ? 10.sp : 14.sp,
                            fontWeight: tabindex == 1
                                ? FontWeight.w700
                                : FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // FeeBalance(studntDetails: widget.studentDetails, tabindex: 0),
          Expanded(
            // height: MediaQuery.of(context).size.height,
            child: TabBarView(
              controller: _tabController,
              children: [
                SingleChildScrollView(
                  child: PayFeeList(
                    studentDetails: widget.studentDetails,
                  ),
                ),
                SingleChildScrollView(
                  child: PayFeeHistory(
                    studentDetails: widget.studentDetails,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
