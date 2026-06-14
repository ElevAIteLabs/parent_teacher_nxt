import 'dart:developer';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

import '../../../api_services/teacherApiServices/userApi.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../responsive.dart';
import '../apply_leaves.dart';

class LeaveHistory extends StatefulWidget {
  const LeaveHistory({Key? key}) : super(key: key);

  @override
  State<LeaveHistory> createState() => _LeaveHistoryState();
}

class _LeaveHistoryState extends State<LeaveHistory> with WidgetsBindingObserver {
  List? listOfLeaves;
  String? leaveNOK;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    getUserLeaveHistory();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      getUserLeaveHistory();
    }
  }

  Future<void> getUserLeaveHistory() async {
    try {
      var response = await UserAPI().leaveHistory(context);
      if (!mounted)
        return; // Prevent setState if widget is no longer in the tree
      if (response['status'] == 'OK') {
        setState(() {
          listOfLeaves = response['details'];
          log("LIST OF USER LEAVES ${response['details']}");
        });
      } else {
        setState(() {
          leaveNOK = response['status'];
          log("LEAVES NOK ${response['details']}");
        });
      }
    } catch (e) {
      log("Error fetching leave history: $e");
      if (!mounted)
        return; // Ensure the widget is still active before calling setState
      setState(() {
        leaveNOK = 'Error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        // Estu.forceNavigateTo(
        //   context,
        //   ApplyLeaves(isEdit: false),
        // );
        didPop;
        false;
      },
      child: Scaffold(
        appBar: globalAppBar(
          context,
          'My leaves history'.tr,
        ),
        body: leaveNOK == "NOK"
            ? _buildNoDataFound()
            : listOfLeaves == null
                ? _buildLoadingIndicator()
                : Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: _buildLeaveList(),
                  ),
      ),
    );
  }

  Widget _buildNoDataFound() {
    return Center(
      child: Lottie.asset(
        Images.NO_DATA_LOTTIE,
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return ListView.builder(
      itemCount: 5, // Number of shimmer loading placeholders
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                shadows: [
                  BoxShadow(
                    color: const Color(0x1E000000),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 16,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          height: 12,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 100,
                          height: 12,
                          color: Colors.grey[300],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLeaveList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: listOfLeaves?.length ?? 0,
      itemBuilder: (context, index) {
        var data = listOfLeaves![index];
        var start = DateTime.parse(data['from_date'].toString());
        var end = DateTime.parse(data['to_date'].toString());

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
          child: GestureDetector(
            onTap: () {
              if (data['status'] == PENDING) {
                // Estu.navigateTo(
                //   context,
                  // ApplyLeaves(
                  //   isEdit: true,
                  //   end_date: end,
                  //   reason: data['leave_reason'].toString(),
                  //   start_date: start,
                  //   leaveTypeId: data['leave_type_id'].toString(),
                  //   type: data['leave_type_name'].toString(),
                  //   url: data['document_uploaded'].toString(),
                  //   id: data['id'].toString(),
                  // ),
                // );
              }
            },
            child: _buildLeaveCard(data, start, end),
          ),
        );
      },
    );
  }

  Widget _buildLeaveCard(Map data, DateTime start, DateTime end) {
    return Stack(
      children: [
        Container(
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            shadows: [
              BoxShadow(
                color: const Color(0x1E000000),
                blurRadius: 4,
                offset: const Offset(0, 1),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    _buildLeaveType(data['leave_type_name']),
                    const SizedBox(height: 8),
                    _buildLeaveDuration(start, end),
                    const SizedBox(height: 8),
                    _buildLeaveReason(data['leave_reason']),
                  ],
                ),
              ),
            ],
          ),
        ),

        // This is the new widget you want to add to the corner
        Positioned(
          top: 0, // Adjust based on your requirement
          right: 0, // Align it to the top-right corner
          child: _buildStatusBadge(data['status']),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(dynamic status) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding:   EdgeInsets.symmetric(horizontal: isTab(context) ?22 :  
               8, vertical: 4.5),
         
          decoration: ShapeDecoration(
            color: _getStatusColor(status),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(6),
                bottomLeft: Radius.circular(6),
              ),
            ),
          ),
          child: Text(
            _getStatusText(status).toString(),
            textAlign: TextAlign.center,
            style:   TextStyle(
              color: Colors.white,
            fontSize: isTab(context) ? 8.sp :  
       
              10,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(dynamic status) {
    switch (status) {
      case APPROVED:
        return const Color(0xFF09B438);
      case REJECTED:
        return Colors.red;
      case PENDING:
        return const Color(0xFFF3981C);
      default:
        return Colors.red;
    }
  }

  String _getStatusText(dynamic status) {
    switch (status) {
      case APPROVED:
        return 'Approved';
      case REJECTED:
        return 'Rejected';
      case PENDING:
        return 'Pending';
      default:
        return 'Cancel';
    }
  }

  Widget _buildLeaveType(String leaveType) {
    return Row(
      children: [
        Text(
          leaveType,
          style:   TextStyle(
            color: Color(0xFF0A0A0A),
          fontSize: isTab(context) ? 10.sp :  
              
             16,
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildLeaveDuration(DateTime start, DateTime end) {
    return Row(
      children: [
        Text(
          "${DateFormat('dd MMM yyyy').format(start)} to ${DateFormat('dd MMM yyyy').format(end)}",
          style:   TextStyle(
            color: tPrimaryColor,
          fontSize: isTab(context) ? 8.sp :  
               12,
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildLeaveReason(String reason) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          Text(
          'Reason : ',
          style: TextStyle(
            color: Color(0xFF757575),
            fontSize:  isTab(context) ? 7.sp :  12,
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(
          width: 70.w,
          child: Text(
            reason,
            style:   TextStyle(
              color: Color(0xFF757575),
   fontSize: isTab(context) ? 7.sp :  
               12,
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w600,
            ),
          ),
        )
      ],
    );
  }
}
