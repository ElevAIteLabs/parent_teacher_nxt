import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

class LeaveDropdown extends StatefulWidget {
  const LeaveDropdown({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<LeaveDropdown> createState() => _LeaveDropdownState();
}

class _LeaveDropdownState extends State<LeaveDropdown> {
  List<String> leaveNames = [];
  List<String> leaveIds = [];
  String initialType =
      "Select leave Type"; // Set an initial value for the dropdown
  bool isDropdownOpen = false;

  @override
  void initState() {
    fetchLeaveTypes();
    super.initState();
  }

  fetchLeaveTypes() async {
    var response = await UserAPI().getLeaveTypes(
      context,
      widget.studntDetails['student_id'].toString(),
    );
    if (response != null && response['status'] == 'OK') {
      setState(() {
        leaveNames = List<String>.from(response['details'].map(
          (leave) => leave['title'].toString(),
        ));
        leaveIds = List<String>.from(response['details'].map(
          (leave) => leave['leave_type_id'].toString(),
        ));
        initialType = leaveNames.isNotEmpty ? leaveNames.first : "";
      });
    } else {
      setState(() {
        leaveNames = []; // Clear the list if an error occurs
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(1.h),
      decoration: BoxDecoration(
        color: tBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          customButton: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                initialType,
                style: TextStyle(
                  color: tGray,
                  fontWeight: FontWeight.w500,
                  fontSize: isTab(context) ? 8.sp : 12.sp,
                ),
              ),
              SizedBox(width: 19),
              Container(
                height: isTab(context) ? 30 : 25,
                width: isTab(context) ? 30 : 25,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  isDropdownOpen
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: isTab(context) ? 40 : 30,
                  color: tPrimaryColor,
                ),
              )
            ],
          ),
          items: leaveNames.map((leaveName) {
            return DropdownMenuItem<String>(
              value: leaveName,
              onTap: () {
                setState(() {
                  print(leaveName);
                });
              },
              child: Text(
                leaveName,
                style: TextStyle(
                  color: tGray,
                  fontWeight: FontWeight.w500,
                  fontSize: isTab(context) ? 8.sp : 12.sp,
                ),
              ),
            );
          }).toList(),
          onMenuStateChange: (value) {
            setState(() {
              isDropdownOpen = value;
            });
          },
          onChanged: (value) async {
            SharedPreferences sharedPreferences =
                await SharedPreferences.getInstance();
            setState(() {
              initialType = value!;
            });
            var idIndex = leaveNames.indexOf(value!);
            var selectedLeaveId = leaveIds[idIndex];
            print(idIndex.toString());
            print(selectedLeaveId);
            print(initialType);
            print(leaveIds);
            sharedPreferences.setString('LEAVES_ID', selectedLeaveId);
            print(leaveNames);
          },
          dropdownStyleData: DropdownStyleData(
              decoration: BoxDecoration(
                  color: tWhite, borderRadius: BorderRadius.circular(10))),
        ),
      ),
    );
  }
}
