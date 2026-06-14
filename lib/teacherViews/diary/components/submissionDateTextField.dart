import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
// import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

class submissionDateTextField extends StatefulWidget {
  const submissionDateTextField({Key? key}) : super(key: key);

  @override
  State<submissionDateTextField> createState() =>
      _submissionDateTextFieldState();
}

class _submissionDateTextFieldState extends State<submissionDateTextField> {
  TextEditingController textarea = TextEditingController();
  DateTime? pickedDate;
  getDateformate(date) {
    var createDate = DateFormat('dd/MM/yyyy').format(DateTime.parse(date));

    return createDate;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          vertical: isTab(context) ? 16 : 16,
          horizontal: isTab(context) ? 10 : 10),
      decoration: BoxDecoration(
          color: Color.fromARGB(255, 225, 223, 223),
          borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            pickedDate == null
                ? getDateformate(DateTime.now().toString()).toString()
                : getDateformate(pickedDate.toString()),
            style: TextStyle(
                color: Colors.black,
                fontSize: isTab(context) ? 10.sp : 13.sp,
                fontWeight: FontWeight.w500),
          ),
          InkWell(
            onTap: () async {
              pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1950),
                  //DateTime.now() - not to allow to choose before today.
                  lastDate: DateTime(2100));
              setState(() {});
            },
            child: Icon(
              Icons.calendar_month,
              color: tPrimaryColor,
            ),
          ),
        ],
      ),
    );
    // TextField(
    //   controller: textarea,
    //   keyboardType: TextInputType.multiline,
    //   // maxLines: 6,
    //   readOnly: true,
    //   decoration: InputDecoration(
    //     suffixIcon: Icon(
    //       Icons.calendar_month,
    //       color: tPrimaryColor,
    //     ),
    //     enabledBorder: OutlineInputBorder(
    //         borderSide: BorderSide(color: tlightGray),
    //         borderRadius: BorderRadius.circular(8)),
    //     focusedBorder: OutlineInputBorder(
    //         borderSide: BorderSide(color: tlightGray),
    //         borderRadius: BorderRadius.circular(8)),
    //     border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    //     hintText: 'Write Remarks',
    //     filled: true,
    //     fillColor: tSecondaryGary,
    //   ),
    // );
  }
}
