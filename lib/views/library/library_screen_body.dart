import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';
import 'package:intl/intl.dart';
import '../../constants/imageConstant.dart';
import '../../responsive.dart';

class LibraryScreenBody extends StatefulWidget {
  const LibraryScreenBody({Key? key, this.studentID}) : super(key: key);
  final studentID;

  @override
  State<LibraryScreenBody> createState() => _LibraryScreenBodyState();
}

class _LibraryScreenBodyState extends State<LibraryScreenBody> {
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
      response = await UserAPI().getStudentLibraryBooksDetails(
        context,
        widget.studentID.toString(),
      );

      if (response != null &&
          response['status'] == 'OK' &&
          response['details'] != null) {
        List<Map<String, dynamic>> newBooks = (response['details'] as List)
            .map((book) => {
                  'title': ' ${book['book_title']}',
                  'author': book['author'],
                  'issue_date': book['issued_date'],
                  'due_date': book['expected_due_date'],
                  'returned_on': book['Book_return_date'] == ""
                      ? book['Book_return_date']
                      : _formatDate(book['Book_return_date'])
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

  String _formatDate(String dateTimeString) {
    DateTime dateTime = DateTime.parse(dateTimeString);
    String formattedDate = DateFormat('yyyy-MM-dd').format(dateTime);
    return dateTimeString == "" ? "" : formattedDate;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: resNOK == 'NOK'
          ? Center(
              child: Container(
          width:       30.h,
                child: Lottie.asset(
                  Images.NO_DATA_LOTTIE,
                ),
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
                      print('returned date');

                      print(book['returned_on'].toString());
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 2, vertical: 3),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: ListTile(
                              title: Column(
                                children: [
                                  Container(
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              width: 40.w,
                                              child: Text('book_name'.tr + ' :',
                                                  style: TextStyle(
                                                      // color: tBlack,
                                                      color: tPrimaryColor,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontSize: isTab(context)
                                                          ? 11.sp
                                                          : 12.sp),
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis),
                                            ),
                                            Container(
                                              width: 40.w,
                                              child: Text(book['title'],
                                                  style: TextStyle(
                                                      // color: tBlack,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: isTab(context)
                                                          ? 10.sp
                                                          : 11.sp),
                                                  maxLines: 2,
                                                  textAlign: TextAlign.start,
                                                  overflow:
                                                      TextOverflow.ellipsis),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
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
                                      Container(
                                        width: 40.w,
                                        child: Text('author'.tr + ' :',
                                            style: TextStyle(
                                                color: tPrimaryColor,
                                                fontWeight: FontWeight.w600,
                                                fontSize: isTab(context)
                                                    ? 11.sp
                                                    : 11.sp)),
                                      ),
                                      Container(
                                        width: 40.w,
                                        child: Text(' ${book['author']}',
                                            style: TextStyle(
                                                color: tBlack,
                                                fontWeight: FontWeight.w600,
                                                fontSize: isTab(context)
                                                    ? 10.sp
                                                    : 11.sp),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis),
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
                                      Container(
                                        width: 40.w,
                                        child: Text('issued_on'.tr + ' :',
                                            style: TextStyle(
                                                color: tPrimaryColor,
                                                fontWeight: FontWeight.w600,
                                                fontSize: isTab(context)
                                                    ? 11.sp
                                                    : 11.sp),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis),
                                      ),
                                      Container(
                                        width: 40.w,
                                        child: Text(' ${book['issue_date']}',
                                            style: TextStyle(
                                                color: tBlack,
                                                fontWeight: FontWeight.w600,
                                                fontSize: isTab(context)
                                                    ? 10.sp
                                                    : 10.sp),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis),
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
                                      Container(
                                        width: 40.w,
                                        child: Text('due_date'.tr + ' :',
                                            style: TextStyle(
                                                color: tPrimaryColor,
                                                fontWeight: FontWeight.w600,
                                                fontSize: isTab(context)
                                                    ? 11.sp
                                                    : 11.sp),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis),
                                      ),
                                      Container(
                                        width: 40.w,
                                        child: Text(
                                            ' ${book['due_date']}'.toString(),
                                            style: TextStyle(
                                                color: tBlack,
                                                fontWeight: FontWeight.w600,
                                                fontSize: isTab(context)
                                                    ? 10.sp
                                                    : 10.sp),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 1.h,
                                  ),
                                  // if (book['returned_on'] != null && book['returned_on'].isNotEmpty && book['returned_on'] == "")
                                  if (book['returned_on'] != null &&
                                      book['returned_on'].isNotEmpty)
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          width: 40.w,
                                          child: Text('returned_on'.tr + ' :',
                                              style: TextStyle(
                                                  color: tPrimaryColor,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: isTab(context)
                                                      ? 13.sp
                                                      : 11.sp),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis),
                                        ),
                                        Container(
                                          width: 40.w,
                                          child: Text(
                                              ' ${book['returned_on']}'
                                                  .toString(),
                                              style: TextStyle(
                                                  color: tBlack,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: isTab(context)
                                                      ? 13.sp
                                                      : 10.sp),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis),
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
                                              : Text("Returned")))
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
