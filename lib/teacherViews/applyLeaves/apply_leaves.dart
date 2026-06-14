// import 'dart:convert';
// ignore_for_file: prefer_const_constructors

import 'dart:developer';
// import 'dart:io';
import 'package:NXT_School_managment_teacher_parent/api_services/teacherApiServices/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
// import 'package:NXT_School_managment_teacher_parent/globalWidgets/customTextFiled.dart';
import 'package:NXT_School_managment_teacher_parent/providers/parentProvider.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/applyLeaves/components/history.dart';
import 'package:NXT_School_managment_teacher_parent/teacherViews/homePage/homePage.dart';
// import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
// import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../responsive.dart';
import '../bottomNavigation.dart/bottomNavigation.dart';

class ApplyLeaves extends StatefulWidget {
  ApplyLeaves(
      {this.isEdit,
      this.end_date,
      this.reason,
      this.start_date,
      this.type,
      this.url,
      this.id,
      this.leaveTypeId});
  final type;
  final start_date;
  final end_date;
  final reason;
  final url;
  final isEdit;
  final leaveTypeId;
  final id;
  @override
  State<ApplyLeaves> createState() => _ApplyLeavesState();
}

class _ApplyLeavesState extends State<ApplyLeaves> {
  var listOfTypes;
  var typesNOK;
  List item = [];

  // NotificationHandler _notificationHandler = NotificationHandler();
  ///demo image
  String? imagedemo =
      "https://ih1.redbubble.net/image.4905811447.8675/flat,750x,075,f-pad,750x1000,f8f8f8.jpg"; // Your image URL
  var endImg;
  bool endImgLoading = false;
  String imageUrl = '';
  TextEditingController controller = TextEditingController();
  var startDate;
  var endDate; // = DateTime.now().add(Duration(days: 1));
  String dropdownValue = "Long leave";
  String selectedId = "";

  Future<List<String>> getTypes() async {
    var response = await UserAPI().getLeaveTypes(context);

    if (response['status'] == 'OK') {
      List<String> items = [];
      var jsonData = response['details'] as List;
      setState(() {
        dropdownValue = response['details'][0]["title"];
        for (var element in jsonData) {
          item.add(element[
              'title']); // Replace "ClassName" with the actual key from your API response
        }
      });

      return items;
    } else {
      throw response.statusCode;
    }
  }

  getTypesOfLeaves() async {
    var response = await UserAPI().getLeaveTypes(context);
    if (response['status'] == 'OK') {
      setState(() {
        // var jsonData = response['details'] as List;

        dropdownValue = response['details'][0]["title"];
        listOfTypes = response['details'];
        // PartnerProvider pro = Provider.of<PartnerProvider>(context, listen: false);
        if (widget.isEdit == true) {
        } else {
          // pro.storeLeaveTypeID(listOfTypes[0]['id']);
          // pro.storeLeaveTypes(listOfTypes[0]['title']);
          // log(pro.leaveTypes.toString());
        }
        log("LIST ${listOfTypes.toString()}");
      });
    } else {
      setState(() {
        typesNOK = response['status'];
        log("LEAVE TYPES NOK ${response['details']}");
      });
    }
  }

  var appliedData;
  var appliedNOK;
  bool postingData = false;
  bool imageUploading = false;
  applyLeaves(url, id) async {
    setState(() {
      postingData = true;
    });
    var param = {
      "leave_type": id.toString(),
      "from_date": startDate.toString(),
      "to_date": endDate.toString(),
      "leave_reason": controller.text.toString(),
      "document_uploaded": url.toString(),
    };
    var response = await UserAPI().applyLeaves(context, param);
    log(response.toString());
    if (response['status'] == 'OK') {
      setState(() {
        appliedData = response['details'];
        postingData = false;
      });
      ParentProvider pro = Provider.of<ParentProvider>(context, listen: false);
      pro.storeImage(null);
      pro.storeLeaveTypeID(null);
      pro.storeLeaveTypes(null);
      setState(() {
        controller.text = '';
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Successfully applied leave"),
        duration: Duration(seconds: 1),
      ));
      Estu.forceNavigateTo(context, LeaveHistory());
    } else {
      setState(() {
        appliedNOK = response['status'];
        postingData = false;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['error'].toString()),
          duration: Duration(seconds: 1),
        ));
      });
    }
  }

  reApplyEdit(ids, url) async {
    setState(() {
      postingData = true;
    });
    var param = {
      "leave_type": ids.toString(),
      "from_date": startDate.toString(),
      "to_date": endDate.toString(),
      "leave_reason": controller.text.toString(),
      "document_uploaded": url.toString(),
      "leave_id": widget.id.toString()
    };
    var response = await UserAPI().reApplyLeave(context, param);
    log(response.toString());
    if (response['status'] == 'OK') {
      setState(() {
        appliedData = response['details'];
        postingData = false;
      });
      ParentProvider pro = Provider.of<ParentProvider>(context, listen: false);
      pro.storeImage(null);
      pro.storeLeaveTypeID(null);
      pro.storeLeaveTypes(null);
      setState(() {
        controller.text = '';
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Leave Updated"),
        duration: Duration(seconds: 1),
      ));
      Estu.forceNavigateTo(context, LeaveHistory());
    } else {
      setState(() {
        appliedNOK = response['status'];
        postingData = false;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['error'].toString()),
          duration: Duration(seconds: 1),
        ));
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getTypesOfLeaves();

    if (widget.isEdit == true) {
      setEditedData();
    } else {
      ParentProvider pro = Provider.of<ParentProvider>(context, listen: false);

      pro.storeImage(null);
      pro.storeLeaveTypeID(null);
      pro.storeLeaveTypes(null);
    }
  }

  setEditedData() {
    ParentProvider pro = Provider.of<ParentProvider>(context, listen: false);

    pro.storeImage(widget.url.toString());
    pro.storeLeaveTypeID(widget.leaveTypeId.toString());
    pro.storeLeaveTypes(widget.type.toString());
    setState(() {
      controller.text = widget.reason.toString();
      startDate = DateTime.parse(widget.start_date.toString());
      endDate = DateTime.parse(widget.end_date.toString());
    });

    log("IMAGE URL ${pro.storeURL}");
    log("TYPE NAME ${pro.leaveTypes}");
    log("TYPE ID ${pro.leaveTypeId}");
    log("REASON ${controller.text}");
    log("START DATE ${startDate}");
    log("END DATE ${endDate}");
    log("ID ${widget.id}");
  }

  bool cancelingLeave = false;

  cancelLeave() async {
    setState(() {
      cancelingLeave = true;
    });
    var param = {
      "leave_id": widget.id.toString(),
    };
    var response = await UserAPI().cancelLeave(context, param);
    log(response.toString());
    if (response['status'] == 'OK') {
      Estu.navigateBack(context);
      setState(() {
        appliedData = response['details'];
        cancelingLeave = false;
      });
      ParentProvider pro = Provider.of<ParentProvider>(context, listen: false);
      pro.storeImage(null);
      pro.storeLeaveTypeID(null);
      pro.storeLeaveTypes(null);
      setState(() {
        controller.text = '';
      });

      Future.delayed(Duration(seconds: 0), () {
        // Show the SnackBar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text('Leave Canceled successfully! Redirecting to homepage'),
            duration: Duration(seconds: 1), // Show the snackbar for 2 seconds
          ),
        );

        // Delay navigation until the snackbar is dismissed
        Future.delayed(Duration(seconds: 2), () {
          Estu.forceNavigateTo(
            context,
            BottomNavigation(
              tabIndexId: 0,
            ),
          );
        });
      });

      // Estu.forceNavigateTo(
      //     context,
      //     BottomNavigation(
      //       tabIndexId: 0,
      //     ));
    } else {
      setState(() {
        appliedNOK = response['status'];
        cancelingLeave = false;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['error'].toString()),
          duration: Duration(seconds: 1),
        ));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    ParentProvider _PartnerProvider =
        Provider.of<ParentProvider>(context, listen: false);
    return WillPopScope(
      onWillPop: () async {
        ParentProvider pro =
            Provider.of<ParentProvider>(context, listen: false);
        pro.storeImage(null);
        pro.storeLeaveTypeID(null);
        pro.storeLeaveTypes(null);
        setState(() {
          controller.text = '';
        });
        if (widget.isEdit == true) {
          Estu.navigateBack(context);
        } else {
          Estu.forceNavigateTo(
              context,
              BottomNavigation(
                tabIndexId: 0,
              ));
        }
        return false;
      },
      child: Consumer<ParentProvider>(
        builder: (context, provider, _) {
          return Scaffold(
            backgroundColor: tBackgraundColor,
            appBar: AppBar(
              scrolledUnderElevation: 0.0,
              leading: GestureDetector(
                onTap: () {
                  _PartnerProvider.storeImage(null);
                  _PartnerProvider.storeLeaveTypeID(null);
                  _PartnerProvider.storeLeaveTypes(null);
                  setState(() {
                    controller.text = '';
                  });
                  if (widget.isEdit == true) {
                    Estu.navigateBack(context);
                  } else {
                    Estu.forceNavigateTo(
                        context,
                        BottomNavigation(
                          tabIndexId: 0,
                        ));
                  }
                },
                child: Container(
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                      Images.ARROWLEFT,
                      scale: 4,
                      color: tPrimaryColor,
                    )
                    //  Icon(
                    //   Icons.keyboard_arrow_left,
                    //   color: tPrimaryColor,
                    //   size: isTab(context) ? 20 : 30,
                    // ),
                    ),
              ),
              automaticallyImplyLeading: false,
              titleSpacing: 0,
              backgroundColor: Colors.white,
              title: Text(
                'my_leaves'.tr,
                style: GoogleFonts.nunito(
                  color: tBlack,
                  fontSize: isTab(context) ? 10.sp : 14.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              centerTitle: true,
              actions: [
                GestureDetector(
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();

                    Estu.forceNavigateTo(context, LeaveHistory());
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.access_time_filled_rounded,
                        color: tPrimaryColor,
                        size: isTab(context) ? 2.5.h : 2.6.h,
                      ),
                      SizedBox(
                        width: 2,
                      ),
                      Text(
                        'History',
                        style: GoogleFonts.nunito(
                          color: tPrimaryColor,
                          fontSize: isTab(context) ? 9.sp : 11.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(
                        width: 12,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(10, 20, 10, 20),
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: tWhite,
                        boxShadow: [tBoxShadow],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 6,
                            ),
                            Text(
                              'Type of leave',
                              style: GoogleFonts.nunito(
                                color: tBlack,
                                fontSize: isTab(context) ? 10.sp : 13.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(
                              height: 6,
                            ),
                            //leave type
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: GestureDetector(
                                onTap: typesNOK == "NOK"
                                    ? () {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                          content: Text("No Leave Type found"),
                                          duration: Duration(seconds: 1),
                                        ));
                                      }
                                    : () {
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();

                                        if (listOfTypes == null ||
                                            listOfTypes.isEmpty) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(SnackBar(
                                            content: Text(
                                                "No Leave Types available"),
                                            duration: Duration(seconds: 2),
                                          ));
                                        } else {
                                          showModalBottomSheet(
                                            context: context,
                                            elevation: 10,
                                            backgroundColor: tWhite,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(20),
                                                topRight: Radius.circular(20),
                                              ),
                                            ),
                                            builder: (BuildContext context) {
                                              return FractionallySizedBox(
                                                heightFactor: 0.8,
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: <Widget>[
                                                    SizedBox(height: 2.h),
                                                    ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.only(
                                                        topLeft:
                                                            Radius.circular(10),
                                                        topRight:
                                                            Radius.circular(10),
                                                      ),
                                                      child: ListTile(
                                                        tileColor: tWhite,
                                                        selected: true,
                                                        selectedTileColor:
                                                            tWhite,
                                                        title: Text(
                                                          "Types of Leave",
                                                          style: GoogleFonts
                                                              .nunito(
                                                            color:
                                                                tPrimaryColor,
                                                            fontSize:
                                                                isTab(context)
                                                                    ? 10.sp
                                                                    : 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                        trailing: IconButton(
                                                          onPressed: () {
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                          icon: Icon(
                                                            Icons.clear,
                                                            color:
                                                                tPrimaryColor,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(height: 1.h),
                                                    Expanded(
                                                      child: ListView.builder(
                                                        itemCount: listOfTypes
                                                                ?.length ??
                                                            0,
                                                        itemBuilder:
                                                            (context, i) {
                                                          var data =
                                                              listOfTypes[i];
                                                          return Container(
                                                            color: i % 2 == 0
                                                                ? tGray
                                                                    .withOpacity(
                                                                        0.1)
                                                                : Colors
                                                                    .transparent,
                                                            child: ListTile(
                                                              selected: provider
                                                                      .leaveTypes ==
                                                                  data['title'],
                                                              selectedTileColor: provider
                                                                          .leaveTypes ==
                                                                      data[
                                                                          'title']
                                                                  ? tPrimaryColor
                                                                      .withOpacity(
                                                                          0.2)
                                                                  : tWhite,
                                                              onTap: () {
                                                                provider.storeLeaveTypes(
                                                                    data['title']
                                                                        .toString());
                                                                provider.storeLeaveTypeID(
                                                                    data['id']
                                                                        .toString());
                                                                log("SELECTED LEAVE TYPE IS ${provider.leaveTypes.toString()}");
                                                                log("SELECTED LEAVE TYPE ID IS ${provider.leaveTypeId.toString()}");

                                                                Navigator.pop(
                                                                    context);
                                                              },
                                                              title: Text(
                                                                data['title']
                                                                    .toString(),
                                                                style:
                                                                    GoogleFonts
                                                                        .nunito(
                                                                  color: tBlack,
                                                                  fontSize: isTab(
                                                                          context)
                                                                      ? 10.sp
                                                                      : 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          );
                                        }
                                      },
                                child: Container(
                                  // height: 40,
                                  width: MediaQuery.of(context).size.width,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: tPrimaryColor.withOpacity(0.1),
                                  ),
                                  child: Padding(
                                    padding:
                                        EdgeInsets.fromLTRB(10, 10, 10, 10),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          provider.leaveTypes == null
                                              ? "Select Leave Type"
                                              : listOfTypes == null ||
                                                      listOfTypes.isEmpty
                                                  ? "No Data Found"
                                                  : provider.leaveTypes
                                                      .toString(),
                                          style: GoogleFonts.nunito(
                                            color: tBlack,
                                            fontSize:
                                                isTab(context) ? 8.sp : 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Icon(
                                          Icons.expand_more,
                                          color: tPrimaryColor,
                                          size: isTab(context) ? 25 : 20,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            //date
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'From date',
                                      style: GoogleFonts.nunito(
                                        color: tBlack,
                                        fontSize:
                                            isTab(context) ? 10.sp : 12.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 6,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();

                                        selectStartDate(context);
                                      },
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Container(
                                          height: 40,
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.4,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                tPrimaryColor.withOpacity(0.1),
                                          ),
                                          child: Center(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  startDate == null
                                                      ? "Start"
                                                      : '${startDate.day.toString()}/${startDate.month.toString()}/${startDate.year.toString()}',
                                                  style: GoogleFonts.nunito(
                                                    color: tBlack,
                                                    fontSize: isTab(context)
                                                        ? 8.sp
                                                        : 10.sp,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                                Image.asset(
                                                  Images.CALENDAR,
                                                  color: tPrimaryColor,
                                                  scale: 5,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'To date',
                                      style: GoogleFonts.nunito(
                                        color: tBlack,
                                        fontSize:
                                            isTab(context) ? 10.sp : 12.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 6,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();

                                        selectEndDate(context);
                                      },
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Container(
                                          height: 40,
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.4,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),
                                          decoration: BoxDecoration(
                                            color:
                                                tPrimaryColor.withOpacity(0.1),
                                          ),
                                          child: Center(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  endDate == null
                                                      ? "End"
                                                      : '${endDate.day.toString()}/${endDate.month.toString()}/${endDate.year.toString()}',
                                                  style: GoogleFonts.nunito(
                                                    color: tBlack,
                                                    fontSize: isTab(context)
                                                        ? 8.sp
                                                        : 10.sp,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                                Image.asset(
                                                  Images.CALENDAR,
                                                  color: tPrimaryColor,
                                                  scale: 5,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 15,
                            ),

                            Text(
                              'Leave reason',
                              style: GoogleFonts.nunito(
                                color: tBlack,
                                fontSize: isTab(context) ? 10.sp : 12.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(
                              height: 6,
                            ),
                            //leave reasone
                            Container(
                              height: 150,
                              decoration: BoxDecoration(
                                color: tPrimaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: TextFormField(
                                  maxLines: 5,
                                  keyboardType: TextInputType.multiline,
                                  style: GoogleFonts.nunito(
                                    fontSize: isTab(context) ? 9.sp : 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: tBlack,
                                  ),
                                  controller: controller,
                                  decoration: InputDecoration(
                                    hintStyle: TextStyle(
                                      overflow: TextOverflow.clip,
                                      fontSize: isTab(context) ? 8.sp : 10.sp,
                                      fontWeight: FontWeight.w500,
                                      color: tGray,
                                    ),
                                    hintText: "Add Reason",
                                    // labelText: 'I am not in a condition to come to the school since I am suffering from fever.',
                                    labelStyle: GoogleFonts.nunito(
                                        fontSize:
                                            isTab(context) ? 13.sp : 15.sp,
                                        fontWeight: FontWeight.w500,
                                        color: tGray),
                                    contentPadding: EdgeInsets.all(5),

                                    border: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    errorBorder: InputBorder.none,
                                    disabledBorder: InputBorder.none,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            // provider.storeURL == null ||
                            //         provider.storeURL == 'null' ||
                            //         provider.storeURL != 1
                            provider.storeURL == null ||
                                    provider.storeURL!.isEmpty ||
                                    provider.storeURL == 'null'
                                ? GestureDetector(
                                    onTap: () async {
                                      FocusManager.instance.primaryFocus
                                          ?.unfocus();

                                      showModalBottomSheet(
                                        isScrollControlled: true,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(20),
                                                topRight: Radius.circular(20))),
                                        useRootNavigator: false,
                                        context: context,
                                        backgroundColor: tWhite,
                                        builder: (context) => StatefulBuilder(
                                          builder: (BuildContext context,
                                              StateSetter setState) {
                                            return Wrap(
                                              children: [
                                                Container(
                                                  height: 40.h,
                                                  child: imageUploading == true
                                                      ? Center(
                                                          child:
                                                              CircularProgressIndicator(
                                                            color:
                                                                tPrimaryColor,
                                                          ),
                                                        )
                                                      : Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceAround,
                                                          children: [
                                                              GestureDetector(
                                                                onTap:
                                                                    (() async {
                                                                  setState(() {
                                                                    imageUploading =
                                                                        true;
                                                                    endImgLoading =
                                                                        true;
                                                                    print(
                                                                        endImgLoading);
                                                                  });
                                                                  String
                                                                      imageUrl =
                                                                      await Estu()
                                                                          .uploadImage(
                                                                              true);
                                                                  print(
                                                                      'Uploaded image URL: $imageUrl');
                                                                  provider.storeImage(
                                                                      imageUrl);
                                                                  setState(() {
                                                                    print(
                                                                        'object');
                                                                    endImg =
                                                                        imageUrl;
                                                                    imageUploading =
                                                                        false;

                                                                    print(
                                                                        endImg);
                                                                    endImgLoading =
                                                                        false;
                                                                    print(
                                                                        endImgLoading);
                                                                  });
                                                                  // imageUrl = await Estu().uploadImage(true);
                                                                  // log(imageUrl.toString());
                                                                  Estu.navigateBack(
                                                                      context);
                                                                }),
                                                                child: Column(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Icon(
                                                                      Icons
                                                                          .camera_alt,
                                                                      color:
                                                                          tPrimaryColor,
                                                                    ),
                                                                    Text(
                                                                      'Camera',
                                                                      style: GoogleFonts.nunito(
                                                                          fontSize: isTab(context)
                                                                              ? 12
                                                                                  .sp
                                                                              : 14
                                                                                  .sp,
                                                                          fontWeight: FontWeight
                                                                              .w500,
                                                                          color:
                                                                              tGray),
                                                                    )
                                                                  ],
                                                                ),
                                                              ),
                                                              GestureDetector(
                                                                onTap:
                                                                    () async {
                                                                  setState(() {
                                                                    endImgLoading =
                                                                        true;
                                                                    imageUploading =
                                                                        true;
                                                                  });
                                                                  String
                                                                      imageUrl =
                                                                      await Estu()
                                                                          .uploadImage(
                                                                              false);
                                                                  print(
                                                                      'Uploaded image URL: $imageUrl');
                                                                  provider.storeImage(
                                                                      imageUrl);

                                                                  setState(() {
                                                                    print(
                                                                        'object');
                                                                    endImg =
                                                                        imageUrl;
                                                                    imageUploading =
                                                                        false;

                                                                    print(
                                                                        endImg);
                                                                    endImgLoading =
                                                                        false;
                                                                  });
                                                                  // imageUrl = await Estu().uploadImage(true);
                                                                  // log(imageUrl.toString());
                                                                  Estu.navigateBack(
                                                                      context);
                                                                },
                                                                child: Column(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Icon(
                                                                      Icons
                                                                          .photo_size_select_actual_outlined,
                                                                      color:
                                                                          tPrimaryColor,
                                                                    ),
                                                                    Text(
                                                                      'Gallery',
                                                                      style: GoogleFonts.nunito(
                                                                          fontSize: isTab(context)
                                                                              ? 12
                                                                                  .sp
                                                                              : 14
                                                                                  .sp,
                                                                          fontWeight: FontWeight
                                                                              .w500,
                                                                          color:
                                                                              tGray),
                                                                    )
                                                                  ],
                                                                ),
                                                              )
                                                            ]),
                                                )
                                              ],
                                            );
                                          },
                                        ),
                                      );
                                      // String imageUrl = await Estu().uploadImage(false);
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width,
                                      height: isTab(context) ? 22.h : 140,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: tGray,
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            Images.UPLOADDATA,
                                            scale: 3,
                                            color: tPrimaryColor,
                                          ),
                                          Text(
                                            'Upload Document',
                                            style: GoogleFonts.nunito(
                                              color: tGray,
                                              fontSize: isTab(context)
                                                  ? 10.sp
                                                  : 12.sp,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          Text(
                                            'Browse files',
                                            style: GoogleFonts.nunito(
                                              color: tPrimaryColor,
                                              fontSize: isTab(context)
                                                  ? 10.sp
                                                  : 12.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                : endImgLoading == true
                                    ? Center(
                                        child: CircularProgressIndicator(
                                          color: tPrimaryColor,
                                        ),
                                      )
                                    : Container(
                                        height: 100,
                                        width: 100,
                                        child: Align(
                                          alignment: Alignment.topRight,
                                          child: GestureDetector(
                                            onTap: () {
                                              provider.storeImage(null);
                                            },
                                            child: CircleAvatar(
                                              radius: 10,
                                              backgroundColor: tred,
                                              child: Center(
                                                child: Icon(
                                                  Icons.clear,
                                                  size: 15,
                                                  color: tWhite,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: provider.storeURL != null &&
                                                    provider.storeURL.isNotEmpty
                                                ? NetworkImage(
                                                    provider.storeURL
                                                        .toString(),
                                                  )
                                                : NetworkImage(
                                                    imagedemo.toString()),
                                            filterQuality: FilterQuality.high,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  widget.isEdit == false
                      ? SizedBox()
                      : cancelingLeave == true
                          ? Center(
                              child: CircularProgressIndicator(
                                color: tPrimaryColor,
                              ),
                            )
                          : GestureDetector(
                              onTap: () {
                                FocusManager.instance.primaryFocus?.unfocus();

                                showMyDialog();
                              },
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                  height: isTab(context) ? 60 : 50,
                                  width:
                                      MediaQuery.of(context).size.width * 0.5,
                                  decoration: BoxDecoration(
                                    color: tWhite,
                                    border: Border.all(
                                      color: tred,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                    // boxShadow: [
                                    //   BoxShadow(
                                    //     color: Colors.black12,
                                    //     spreadRadius: 1,
                                    //     blurRadius: 1,
                                    //   ),
                                    // ],
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Cancel leave',
                                      style: GoogleFonts.nunito(
                                        color: tred,
                                        fontSize:
                                            isTab(context) ? 12.sp : 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                  SizedBox(
                    height: 20,
                  ),
                  // Text("data"),
                  // typesNOK == "NOK"
                  //     ? SizedBox()
                  //     :
                  postingData == true
                      ? Container(
                          height: 70,
                          width: MediaQuery.of(context).size.width,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: tPrimaryColor,
                            ),
                          ),
                        )
                      : Align(
                          alignment: Alignment.bottomCenter,
                          child: GestureDetector(
                            onTap: () {
                              print("gggggggggggggggggg");
                              if (widget.isEdit == true) {
                                reApplyEdit(provider.leaveTypeId.toString(),
                                    provider.storeURL.toString());
                              } else if (provider.leaveTypes == null) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  content: Text("Select Leave Type"),
                                  duration: Duration(seconds: 1),
                                ));
                              } else if (startDate == null) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  content: Text("Select Start Date"),
                                  duration: Duration(seconds: 1),
                                ));
                              } else if (endDate == null) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  content: Text("Select End Date"),
                                  duration: Duration(seconds: 1),
                                ));
                              } else {
                                applyLeaves(
                                    provider.storeURL == 1
                                        ? null
                                        : provider.storeURL.toString(),
                                    provider.leaveTypeId.toString());
                              }
                            },
                            child: Container(
                              height: isTab(context) ? 60 : 50,
                              width: MediaQuery.of(context).size.width * 0.5,
                              decoration: BoxDecoration(
                                color: tPrimaryColor,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: tPrimaryColor,
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    spreadRadius: 2,
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  'Submit',
                                  style: GoogleFonts.nunito(
                                    color: tWhite,
                                    fontSize: isTab(context) ? 11.sp : 16.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                  SizedBox(
                    height: 30,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> selectStartDate(BuildContext context) async {
    startDate = DateTime.now();

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: startDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: tPrimaryColor, // header background color
              onPrimary: tWhite, // header text color
              onSurface: tBlack, // body text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: tBlack, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != startDate)
      setState(() {
        startDate = picked;
        log(startDate.toString());
      });
  }

  Future<void> selectEndDate(BuildContext context) async {
    endDate = startDate == null ? DateTime.now() : startDate;

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: endDate,
      firstDate: endDate,
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: tPrimaryColor, // header background color
              onPrimary: tWhite, // header text color
              onSurface: tBlack, // body text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: tBlack, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != endDate)
      setState(() {
        endDate = picked;
      });
  }

  showMyDialog() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: tWhite,
          title: Text(
            'Are you sure, do you want cancel your leave request?',
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 12.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Align(
                  alignment: Alignment.bottomCenter,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        cancelLeave();
                      });
                    },
                    child: Container(
                      height: 45,
                      width: MediaQuery.of(context).size.width * 0.3,
                      decoration: BoxDecoration(
                        color: tPrimaryColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: tPrimaryColor,
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            spreadRadius: 2,
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'Yes',
                          style: GoogleFonts.nunito(
                            color: tWhite,
                            fontSize: isTab(context) ? 10.sp : 14.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Estu.navigateBack(context);
                  },
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: 45,
                      width: MediaQuery.of(context).size.width * 0.3,
                      decoration: BoxDecoration(
                        color: tWhite,
                        border: Border.all(
                          color: tred,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(10),
                        // boxShadow: [
                        //   BoxShadow(
                        //     color: Colors.black12,
                        //     spreadRadius: 2,
                        //     blurRadius: 2,
                        //   ),
                        // ],
                      ),
                      child: Center(
                        child: Text(
                          'No',
                          style: GoogleFonts.nunito(
                            color: tred,
                            fontSize: isTab(context) ? 10.sp : 14.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }
}
