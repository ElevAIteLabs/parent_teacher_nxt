import 'dart:developer';

import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';

import 'package:flutter/material.dart';
import 'package:flutter_shimmer/flutter_shimmer.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

import '../../../api_services/teacherApiServices/userApi.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../globalFuctions/globalFunctions.dart';
import '../../../responsive.dart';
import '../../MarkSheetScreen/components/uploadMarksheet.dart';
// import '../../childassessment/stdentdetailslist/componants/uploadMarksheet.dart';

class StudentDetailsList extends StatefulWidget {
  final classId;
  final sectionId;
  final examId;
  final subjectId;
  final subjectName;
  final examName;
  StudentDetailsList(
      {this.classId,
      this.sectionId,
      this.examId,
      this.subjectId,
      this.examName,
      this.subjectName});

  @override
  State<StudentDetailsList> createState() => _StudentDetailsListState();
}

class _StudentDetailsListState extends State<StudentDetailsList> {
  // ScrollController _scrollController = ScrollController();

  ScrollController scrollController = new ScrollController();
  var totalPages;
  var currentPage;
  bool isLoading = false;
  int page = 0;
  late List myData = [];
  var resNOK;
  var res;
  var errorMessage;
  var minus = 1;
  fetchData(isUpdatingFromUser, search) async {
    print('fetchReferals');
    setState(() {
      isLoading = true;
    });
    Map<String, String> params;
    try {
      params = {
        "class_id": widget.classId.toString(),
        "section_id": widget.sectionId.toString(),
        "exam_id": widget.examId.toString(),
        "subject_id": widget.subjectId.toString(),
        "page": page.toString(),
        "search_key": search == null ? "" : search.toString()
      };

      res = await UserAPI().getExamStudents(context, params);

      setState(() {
        if (!myData.contains(res['details'])) {
          myData.addAll(res['details']);
        }

        totalPages = res['total_pages'];
        currentPage = res['current_page'];

        log('totalPages');
        log(totalPages);
        log('totalPages');

        print('myRefer');
        resNOK = res['status'];
        print(myData.toString());
        examName = res['exam_name'];
        className = res['class_name'];
        sectionName = res['section_name'];
        subject = res['subject'];
        log(res.toString());
      });
    } catch (error) {
      setState(() {
        isLoading = false;
        if (myData.isNotEmpty) {
        } else {
          resNOK = res['status'];
          print('Failed to fetch referals. $error');
          errorMessage = 'Failed to fetch referals.';
          myData.clear();
        }
      });
    }
  }

  void _onSearchTextChanged(String value) {
    setState(() {
      searchKey = value;
      page = 0; // Reset page to 0 when a new search is initiated
      myData.clear(); // Clear existing data
      fetchData(false, value);
    });
  }

  var examName;
  var className;
  var sectionName;
  var subject;

  @override
  void initState() {
    scrollController.addListener(_scrollListener);
    fetchData(false, searchKey);
    // TODO: implement initState
    super.initState();
    controller = TextEditingController();
  }

  // _scrollListener() {
  //   log('Api ttttttttttt');

  //   if (scrollController.offset >= scrollController.position.maxScrollExtent &&
  //       !scrollController.position.outOfRange) {
  //     if (currentPage < totalPages - 1) {
  //       // if (currentPage == totalPages - 1) {
  //       log(page.toString());
  //       log(totalPages.toString());

  //       setState(() {
  //         log('Api reHitted');
  //         page++;
  //         log(page.toString());
  //         fetchData(false, searchKey);
  //       });
  //     }
  //   }
  // }
  _scrollListener() {
    if (scrollController.offset >= scrollController.position.maxScrollExtent &&
        !scrollController.position.outOfRange &&
        !isLoading) {
      if (currentPage < totalPages - 1) {
        log(page.toString());
        log(totalPages.toString());

        setState(() {
          log('Api reHitted');
          page++;
          log(page.toString());
          fetchData(false, searchKey);
        });
      }
    }
  }

  var searchKey;
  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
  // void dispose() {
  //   _scrollController.removeListener(_scrollListener);
  //   _scrollController.dispose();
  //   super.dispose();
  // }

  late TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackgraundColor,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        centerTitle: false,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.examName == null ? " " : widget.examName.toString(),
              style: GoogleFonts.nunito(
                  fontSize: isTab(context) ? 10.sp : 12.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w600),
            ),
            Row(
              children: [
                Text(
                  className == null ? "" : className.toString(),
                  style: GoogleFonts.nunito(
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
              fontSize:isTab(context)?9.sp: 10.sp),
                ),
                Text(
                  "(${widget.subjectName})",
                  style: GoogleFonts.nunito(
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                      fontSize:isTab(context)?8.sp: 10.sp),
                ),
              ],
            ),
          ],
        ),
        leading: IconButton(
          onPressed: () {
            Estu.navigateBack(context);
          },
          icon: Container(
              margin: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
              ),
              child: Image.asset(
                Images.ARROWLEFT,
                scale: 4,
              )),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 16, right: 16, top: 16),
            child: Container(
              decoration: BoxDecoration(
                  boxShadow: [tSarchBoxShadow],
                  borderRadius: BorderRadius.circular(10)),
              child: TextField(
                controller: controller,
                //     onChanged: _onSearchTextChanged,

                onSubmitted: _onSearchTextChanged,
                cursorColor: tBlack,
                decoration: InputDecoration(
                  suffixIcon: controller.text.isEmpty
                      ? SizedBox()
                      : GestureDetector(
                          onTap: () {
                            setState(() {
                              controller.clear();
                              searchKey = null;
                              page =
                                  0; // Reset page to 0 when a new search is initiated
                              myData.clear(); // Clear existing data
                              fetchData(false, searchKey);
                            });
                          },
                          child: Icon(
                            Icons.clear,
                            color: tred,
                          ),
                        ),
                  border: InputBorder.none,
                  filled: true,
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(color: Colors.white),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(color: Colors.white),
                  ),
                  hintStyle: GoogleFonts.nunito(color: Colors.grey),
                  prefixIcon: Icon(
                    Icons.search,
                    color: tGray,
                  ),
                  fillColor: tWhite,
                  hintText: 'Search student name ', //or roll no.',
                ),
              ),
            ),
          ),
          // SizedBox(
          //   height: 1.h,
          // ),
          // pendingMarksheetCalDetailsCard(),
          SizedBox(
            height: 1.h,
          ),
          resNOK == "NOK"
              ? Center(
                  child: Lottie.asset(
                    Images.NO_DATA_LOTTIE,
                  ),
                )
              : myData.isEmpty
                  ? ListView.builder(
                      itemCount: 3,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return ListTileShimmer();
                        // Shimmer.fromColors(
                        //   baseColor: Colors.grey[300]!,
                        //   highlightColor: Colors.grey[100]!,
                        //   child: Container(
                        //     margin: EdgeInsets.symmetric(
                        //         vertical: 8.0, horizontal: 16.0),
                        //     width: double.infinity,
                        //     height: 8.h,
                        //     decoration: BoxDecoration(
                        //         color: Colors.white,
                        //         borderRadius: BorderRadius.circular(8)),
                        //   ),
                        // );
                      },
                    )
                  //  Center(
                  //     child: CircularProgressIndicator(color: tPrimaryColor))
                  : Expanded(
                      child: ListView.builder(
                      padding:
                          EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                      shrinkWrap: true,
                      itemCount: myData.length + 1,
                      scrollDirection: Axis.vertical,
                      controller: scrollController,
                      itemBuilder: (context, index) {
                        if (index < myData.length) {
                          var data = myData[index];
                          return studentDetailsCard(
                            subjectName: widget.subjectName,
                            data: data,
                            load: () {
                              setState(() {
                                page =
                                    0; // Reset page to 0 when a new search is initiated
                                myData.clear(); // Clear existing data
                                print('page ${page.toString()}');
                                fetchData(true, searchKey);
                              });
                            },
                            param: {
                              "class_id": data['class_id'].toString(),
                              "section_id": data['section_id'].toString(),
                              "exam_id": data['exam_id'].toString(),
                              "subject_id": data['subject_id'].toString(),
                              "student_id":
                                  data['student']['user_id'].toString(),
                            },
                            subjectID: widget.subjectId.toString(),
                          );
                        } else if (isLoading) {
                          // Display the progress indicator only when loading more data
                          return FittedBox(
                            fit: BoxFit.fill,
                            child: ListTileShimmer(),
                          );
                        } else {
                          // Optional: You can display an error message here if needed
                          // return Center(
                          //   child: Text(
                          //     errorMessage ?? "Something went wrong!",
                          //     style: TextStyle(
                          //       color: Colors.red,
                          //       fontSize: 18.0,
                          //     ),
                          //     textAlign: TextAlign.center,
                          //   ),
                          // );
                          return SizedBox(); // Return an empty container if you don't want to display an error message
                        }
                      },
                    ))
        ],
      ),
    );
  }
}

class Sarchbox extends StatelessWidget {
  const Sarchbox({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          boxShadow: [tSarchBoxShadow],
          borderRadius: BorderRadius.circular(10)),
      child: TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          filled: true,
          contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(color: Colors.white),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(color: Colors.white),
          ),
          hintStyle: GoogleFonts.nunito(color: Colors.grey),
          prefixIcon: Icon(
            Icons.search,
            color: tGray,
          ),
          fillColor: tWhite,
          hintText: 'Search student name or roll no.',
        ),
      ),
    );
  }
}

class pendingMarksheetCalDetailsCard extends StatelessWidget {
  const pendingMarksheetCalDetailsCard({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 16, right: 16),
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
          color: tgreen.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          Image.asset(
            Images.EXLAMENTORYSIGN,
            scale: isTab(context) ? 2.0 : 3.0,
          ),
          SizedBox(
            width: 2.w,
          ),
          Text(
            "120",
            style: GoogleFonts.nunito(
                color: tBlack,
                fontWeight: FontWeight.w600,
                fontSize: isTab(context) ? 10.sp : 12.sp),
          ),
          SizedBox(
            width: 1.w,
          ),
          Text(
            "Student’s Marksheets are pending to upload",
            style: GoogleFonts.nunito(
                color: tBlack,
                fontWeight: FontWeight.w500,
                fontSize: isTab(context) ? 12.sp : 10.sp),
          )
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class studentDetailsCard extends StatefulWidget {
  studentDetailsCard({
    this.data,
    this.load,
    this.param,
    this.subjectID,
    this.subjectName,
  });
  var data;
  var load;
  var param;
  var subjectID;
  var subjectName;
  @override
  State<studentDetailsCard> createState() => _studentDetailsCardState();
}

class _studentDetailsCardState extends State<studentDetailsCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print('here');
        print(widget.data);
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        decoration: BoxDecoration(
            color: tWhite,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [tSarchBoxShadow]),
        margin: EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundImage: widget.data['student']?['profile_photo'] !=
                                null &&
                            widget.data['student']['profile_photo']!.isNotEmpty
                        ? NetworkImage(widget.data['student']['profile_photo'])
                        : NetworkImage(
                            "https://cdn-icons-png.flaticon.com/512/149/149071.png"),
                  ),
                  SizedBox(
                    width: 3.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: isTab(context) ? 38.w : 40.w,
                        child: Text(
                          widget.data['student']['profile_photo'] == null
                              ? 'Student'
                              : widget.data['student']['student_name'],
                          style: GoogleFonts.nunito(
                              color: tBlack,
                              fontWeight: FontWeight.w600,
                              fontSize: isTab(context) ? 10.sp : 12.sp),
                          maxLines: 2,
                          overflow: TextOverflow.clip,
                        ),
                      ),
                      Text(
                        widget.data['student']['rool_number'] == null
                            ? 'Roll Number'
                            : "Roll No. ${widget.data['student']['rool_number'].toString()}",
                        style: GoogleFonts.nunito(
                            color: tGray,
                            fontWeight: FontWeight.w500,
                            fontSize: isTab(context) ? 8.sp : 10.sp),
                      ),
                    ],
                  )
                ],
              ),
            ),
            widget.data['status'] == MARKS_UPDATED ||
                    widget.data['attandance'] == PRESENT
                ? GestureDetector(
                    onTap: () {
                      print("mmmmmmmmmmmmmmmm");
                      showSelectSectionBottomSheet(widget.data,
                          widget.subjectID, widget.load, widget.subjectName);
                    },
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          width: 2,
                          color: tgreen,
                        ),
                      ),
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 6, horizontal: 5),
                        child: Center(
                          child: Text(
                            "View Result",
                            style: GoogleFonts.nunito(
                                color: tgreen,
                                fontWeight: FontWeight.w600,
                                fontSize: isTab(context) ? 8.sp : 12.sp),
                          ),
                        ),
                      ),
                    ),
                  )
                : widget.data['attandance'] == NOT_MARKED
                    ? Row(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  print("ddddddd");
                                  showSelectSectionBottomSheet(
                                      widget.data,
                                      widget.subjectID,
                                      widget.load,
                                      widget.subjectName);
                                },
                                child: Image.asset(
                                  Images.UPLOADICON,
                                  scale: isTab(context) ? 2 : 4,
                                ),
                              ),
                              SizedBox(
                                width: 2.5.w,
                              ),
                              GestureDetector(
                                onTap: () async {
                                  // var examData;
                                  // var examNOK;
                                  // var response = await UserAPI().markAbsentData(context, widget.param);

                                  // if (response['status'] == 'OK') {
                                  //   setState(() {
                                  //     examData = response["details"];
                                  //     widget.load();
                                  //   });
                                  //   log("UPDATE DATA ${response["details"].toString()}");
                                  // } else {
                                  //   setState(() {
                                  //     examNOK = response["status"];
                                  //     log("NOT UPDATE ${response.toString()}");
                                  //   });
                                  // }
                                  print('im heeree');
                                  print(widget.param);
                                  showAbsentConfirmDialog(context, () async {
                                    var examData;
                                    var examNOK;
                                    var response = await UserAPI()
                                        .markAbsentData(context, widget.param);

                                    if (response['status'] == 'OK') {
                                      setState(() {
                                        examData = response["details"];
                                        widget.load();
                                        print(examData);
                                      });
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                        content: Text("Updated"),
                                        duration: Duration(seconds: 1),
                                      ));
                                      log("UPDATE DATA ${response["details"].toString()}");
                                      Estu.navigateBack(context);
                                    } else {
                                      setState(() {
                                        examNOK = response["status"];
                                        log("NOT UPDATE ${response.toString()}");
                                        print(examNOK);
                                      });
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                        content:
                                            Text(response["error"].toString()),
                                        duration: Duration(seconds: 1),
                                      ));

                                      Estu.navigateBack(context);
                                    }
                                  });
                                  //
                                },
                                child: Image.asset(
                                  Images.ABSENDICON,
                                  scale: isTab(context) ? 2 : 4,
                                ),
                              ),
                              SizedBox(
                                width: 1.w,
                              )
                            ],
                          )
                        ],
                      )
                    : widget.data['attandance'] == PRESENT
                        ? GestureDetector(
                            onTap: () {
                              print("kkkkk");
                              //   showSelectSectionBottomSheet(widget.data, widget.subjectID, widget.load);
                            },
                            child: Image.asset(
                              Images.UPLOADICON,
                              scale: isTab(context) ? 3 : 4,
                            ),
                          )
                        : widget.data['attandance'] == ABSENT
                            ? GestureDetector(
                                onTap: () {},
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      width: 2,
                                      color: tred,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 6, horizontal: 18),
                                    child: Center(
                                      child: Text(
                                        "Absent",
                                        style: GoogleFonts.nunito(
                                            color: tred,
                                            fontWeight: FontWeight.w600,
                                            fontSize:
                                                isTab(context) ? 8.sp : 14.sp),
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : SizedBox()
          ],
        ),
      ),
    );
  }

  showSelectSectionBottomSheet(data, subjectID, loadData, subjectName) {
    return showModalBottomSheet(
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      context: context,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
              top: 10,
              right: 20,
              left: 20,
              bottom: MediaQuery.of(context).viewInsets.bottom),
          child: MarksheetUploadbottomsheet(
            subjectname: widget.subjectName,
            data: data,
            subjectID: subjectID,
            loadData: () {
              // This is called when the bottom sheet is closed
              loadData(); // Trigger the reload on the parent screen
            },
          ),
        );
      },
    );
  }
}

showAbsentConfirmDialog(context, onTap) {
  return showDialog(
      context: context,
      builder: (_) => AlertDialog(
            backgroundColor: tWhite,
            title: Text(
              "Hold up! 🤔Was this student really absent for the exam?",
              textAlign: TextAlign.center,
              style: GoogleFonts.nunito(
                  color: tBlack, fontWeight: FontWeight.w700, fontSize: 14.sp),
            ),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                      onTap: onTap,
                      child: Container(
                        height: 45,
                        width: MediaQuery.of(context).size.width * 0.3,
                        decoration: BoxDecoration(
                          color: tgreen,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
                            child: Text(
                              "Yes, Absent",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.nunito(
                                  color: tWhite,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.sp),
                            ),
                          ),
                        ),
                      )),
                  GestureDetector(
                      onTap: () {
                        Estu.navigateBack(context);
                      },
                      child: Container(
                        height: 45,
                        width: MediaQuery.of(context).size.width * 0.3,
                        decoration: BoxDecoration(
                            color: tWhite,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: tred,
                            )),
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
                            child: Text(
                              "No",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.nunito(
                                  color: tred,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.sp),
                            ),
                          ),
                        ),
                      )),
                ],
              )
            ],
          ));
}
