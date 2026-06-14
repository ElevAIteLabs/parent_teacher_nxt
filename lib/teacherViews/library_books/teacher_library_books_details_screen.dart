import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

import '../../api_services/teacherApiServices/userApi.dart';
import '../../constants/imageConstant.dart';
import '../../responsive.dart';

class TeacherLibraryBooksBody extends StatefulWidget {
  const TeacherLibraryBooksBody({Key? key, this.studentID}) : super(key: key);
  final studentID;

  @override
  State<TeacherLibraryBooksBody> createState() =>
      _TeacherLibraryBooksBodyState();
}

class _TeacherLibraryBooksBodyState extends State<TeacherLibraryBooksBody> {
  List<Map<String, dynamic>> books = [];
  var response;

  int offset = 0;
  int itemsPerPage = 10;
  bool isLoading = false;
  var resNOK;
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    _loadMoreBooks();
    super.initState();

    // Add a listener to the scroll controller to detect when the user reaches the end
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        _loadMoreBooks();
      }
    });
  }

// books issued
  Future<void> _loadMoreBooks() async {
    if (isLoading) return;

    setState(() {
      isLoading = true;
    });

    try {
      response = await UserAPI().getLibrarybooksDetails(
        context,
      );
      print('LIBRARY API RESPONSE<<<<<$response');
      if (response != null &&
          response['status'] == 'OK' &&
          response['details'] != null) {
        List<Map<String, dynamic>> newBooks = (response['details'] as List)
            .map((book) => {
                  'title': ' ${book['book_title']}',
                  'author': book['author'],
                  'issue_date': book['issued_date'],
                  'Book_return_date': book['Book_return_date'],
                  'expected_due_date': book['expected_due_date'],
                })
            .toList();

        setState(() {
          books = newBooks;
          offset += itemsPerPage;
          isLoading = false;
        });
      } else {
        setState(() {
          resNOK = response['status'];
        });
      }
    } catch (e) {
      print('Error: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
      child: resNOK == 'NOK'
          ? Center(
                    child: Lottie.asset(
                      width:62.w,
                      Images.NO_DATA_LOTTIE,
                    ),
                  )
          : books.isEmpty && isLoading
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : ListView.builder(
                  controller: _scrollController,
                  itemCount: books.length + 1,
                  itemBuilder: (context, index) {
                    if (index < books.length) {
                      Map<String, dynamic> book = books[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 3),
                        child: Container(
                          decoration: BoxDecoration(
                              boxShadow: [tBoxShadow],
                              color: tWhite,
                              borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12.0),
                            child: ListTile(
                              title: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('book_name'.tr + ' :',
                                          style: TextStyle(
                                              // color: tBlack,
                                              color: tPrimaryColor,
                                              fontWeight: FontWeight.w700,
                                              fontSize: isTab(context)
                                                  ? 10.sp
                                                  : 12.sp)),
                                      Container(
                                        width: isTab(context) ? 60.w : 55.w,
                                        child: Text(
                                          book['title'],
                                          style: TextStyle(
                                              // color: tBlack,
                                              fontWeight: FontWeight.w600,
                                              fontSize: isTab(context)
                                                  ? 9.sp
                                                  : 11.sp),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  )
                                ],
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('author'.tr + ' :',
                                          style: TextStyle(
                                              color: tPrimaryColor,
                                              fontWeight: FontWeight.w600,
                                              fontSize: isTab(context)
                                                  ? 8.sp
                                                  : 10.sp)),
                                      Text(
                                        ' ${book['author']}',
                                        style: TextStyle(
                                            color: tBlack,
                                            fontWeight: FontWeight.w600,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'issued_on'.tr + ' :',
                                        style: TextStyle(
                                            color: tPrimaryColor,
                                            fontWeight: FontWeight.w600,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp),
                                      ),
                                      Text(
                                        ' ${book['issue_date']}',
                                        style: TextStyle(
                                            color: tBlack,
                                            fontWeight: FontWeight.w600,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Expected due date'.tr + ' :',
                                        style: TextStyle(
                                            color: tPrimaryColor,
                                            fontWeight: FontWeight.w600,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp),
                                      ),
                                      Text(
                                        book['expected_due_date'].toString(),
                                        style: TextStyle(
                                            color: tBlack,
                                            fontWeight: FontWeight.w600,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Return date'.tr + ' :',
                                        style: TextStyle(
                                            color: tPrimaryColor,
                                            fontWeight: FontWeight.w600,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp),
                                      ),
                                      Text(
                                        book['Book_return_date'].toString(),
                                        style: TextStyle(
                                            color: tBlack,
                                            fontWeight: FontWeight.w600,
                                            fontSize:
                                                isTab(context) ? 8.sp : 10.sp),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  Center(
                                      child: Container(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 6, horizontal: 20),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: tPrimaryColor, width: 2),
                                          ),
                                          child: (book['Book_return_date'] ==
                                                      null ||
                                                  book['Book_return_date'] ==
                                                      '')
                                              ? Text("Not yet returned")
                                              : Text("Returned"))),

                                              
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    } else {
                      if (isLoading) {
                        return Center(
                          child: CircularProgressIndicator(),
                        );
                      } else {
                        return Container();
                      }
                    }
                  },
                ),
    );
  }
}
