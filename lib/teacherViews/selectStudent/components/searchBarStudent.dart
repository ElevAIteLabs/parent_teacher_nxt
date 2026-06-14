import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/teacherConstants/constants.dart';
import '../../../constants/teacherConstants/imageConstant.dart';
import '../../../responsive.dart';

class SearchBarStudent extends StatefulWidget {
  SearchBarStudent({
    required this.getSearch,
    this.getSort,
    required this.searchList,
    required this.intaialText,
  });
  final Function getSearch;
  final getSort;
  final List searchList;
  final String intaialText;
  @override
  State<SearchBarStudent> createState() => _SearchBarStudentState();
}

class _SearchBarStudentState extends State<SearchBarStudent> {
  final searchController = TextEditingController();
  search() {}

  @override
  void initState() {
    super.initState();
    searchController.text = widget.intaialText;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: isTab(context) ? 5.h : 5.h,
            decoration: BoxDecoration(
                boxShadow: [tBoxShadow],
                color: tWhite,
                borderRadius: BorderRadius.all(Radius.circular(6))),
            child: TextFormField(
              controller: searchController,
              onEditingComplete: () {
                log(searchController.text);
                // var text = searchController..text;
                // log(text.toString());
                if (widget.searchList.isNotEmpty) {
                  widget.getSearch(widget.searchList, searchController.text);
                } else {
                  widget.getSearch(searchController.text);
                }
              },
              maxLines: 1,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                      color: tWhite.withOpacity(0.5),
                      width: isTab(context) ? 1.5 : 1.5),
                ),
                contentPadding: EdgeInsets.symmetric(
                    vertical: isTab(context) ? 10 : 10,
                    horizontal: isTab(context) ? 12 : 12),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                      color: tWhite.withOpacity(0.5),
                      width: isTab(context) ? 1.5 : 1.5),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                      color: tWhite.withOpacity(0.5),
                      width: isTab(context) ? 1.5 : 1.5),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                      color: tWhite.withOpacity(0.5),
                      width: isTab(context) ? 1.5 : 1.5),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                      color: tWhite.withOpacity(0.5),
                      width: isTab(context) ? 1.5 : 1.5),
                ),
                filled: true,
                fillColor: tWhite,
                isDense: true,
                hintText: 'Search students',
                hintStyle: TextStyle(
                    fontSize: isTab(context) ? 10.sp : 12.sp, color: tGray),
                prefixIcon: Image.asset(
                  Images.SEARCH,
                  scale: isTab(context) ? 2 : 3,
                ),
                // IconButton(
                //     onPressed: () {},
                //     icon: Icon(
                //       Icons.search,
                //       size: 35,
                //       color: tGray,
                //     ))
              ),
            ),
          ),
        ),
        // SizedBox(
        //   width: isTab(context) ? 2.w : 2.w,
        // ),
        // InkWell(
        //   onTap: () {
        //     widget.getSort();
        //   },
        //   child: Container(
        //     padding: EdgeInsets.symmetric(vertical: isTab(context) ? 0.1.h : 0.7.h, horizontal: isTab(context) ? 1.5.w : 2.5.w),
        //     decoration: BoxDecoration(color: tWhite, borderRadius: BorderRadius.circular(6), boxShadow: [tBoxShadow]),
        //     child: Row(
        //       children: [
        //         Image.asset(
        //           Images.ARROWDOWN,
        //           scale: isTab(context) ? 3 : 4,
        //         ),
        //         SizedBox(
        //           width: isTab(context) ? 2.w : 2.w,
        //         ),
        //         Column(
        //           children: [
        //             Text(
        //               'A',
        //               style: TextStyle(color: tBlack, fontSize: isTab(context) ? 7.sp : 8.sp, fontWeight: FontWeight.w600),
        //             ),
        //             SizedBox(
        //               height: isTab(context) ? 0.1.h : 0.1.h,
        //             ),
        //             Text(
        //               'Z',
        //               style: TextStyle(color: tBlack, fontSize: isTab(context) ? 7.sp : 8.sp, fontWeight: FontWeight.w600),
        //             ),
        //             SizedBox(
        //               height: isTab(context) ? 0.5.h : 0.5.h,
        //             ),
        //           ],
        //         ),
        //       ],
        //     ),
        //   ),
        // )
      ],
    );
  }
}
