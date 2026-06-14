import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/constants.dart';

class AddressCard extends StatefulWidget {
  const AddressCard({Key? key}) : super(key: key);

  @override
  State<AddressCard> createState() => _AddressCardState();
}

class _AddressCardState extends State<AddressCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: isTab(context) ? 12 : 6.w,
            vertical: isTab(context) ? 12 : 7),
        decoration: BoxDecoration(
            boxShadow: [tBoxShadow],
            color: tWhite,
            borderRadius: BorderRadius.circular(8)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Madhapur',
              style: TextStyle(
                color: tBlack,
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(
              height: 0.4.h,
            ),
            Text(
              'Reached : 09:00 AM',
              style: TextStyle(
                  color: tGray,
                  fontSize: isTab(context) ? 5.sp : 8.sp,
                  fontWeight: FontWeight.w400),
            ),
            SizedBox(
              height: 0.4.h,
            ),
            Text(
              'Left : 09:00 AM',
              style: TextStyle(
                  color: tGray,
                  fontSize: isTab(context) ? 5.sp : 8.sp,
                  fontWeight: FontWeight.w400),
            ),
            SizedBox(
              height: 0.6.h,
            ),
            //    Row(
            //      children: [
            //          Image.asset(
            //    Images.MEMBEERS,
            //    scale:isTab(context)?3.5: 4.5,
            //  ),
            //  SizedBox(
            //    width: 1.w,
            //  ),
            //  Text(
            //    '30',
            //    style: TextStyle(
            //        color: tBlack,
            //        fontSize: isTab(context) ? 6.sp : 8.sp,
            //        fontWeight: FontWeight.w400),
            //  ),
            //  SizedBox(
            //    width: 2.w,
            //  ),
            //  Image.asset(
            //    Images.CORRECT,
            //    scale:isTab(context)?3.5: 4.5,
            //  ),
            //  SizedBox(
            //    width: 1.w,
            //  ),
            //  Text(
            //    '6',
            //    style: TextStyle(
            //        color: tPrimaryColor,
            //        fontSize: isTab(context) ? 6.sp : 8.sp,
            //        fontWeight: FontWeight.w500),
            //  ),
            //  SizedBox(
            //    width: 3.w,
            //  ),
            //  Image.asset(
            //    Images.INCORRECT,
            //    scale:isTab(context)?3.5: 4.5,
            //  ),
            //  SizedBox(
            //    width: 0.5.w,
            //  ),
            //  Text(
            //    '6',
            //    style: TextStyle(
            //        color: Colors.red,
            //        fontSize: isTab(context) ? 7.sp : 8.sp,
            //        fontWeight: FontWeight.w600),
            //  ),
            // Spacer(),
            //  GestureDetector(onTap: (){},
            //   child: Icon(Icons.keyboard_arrow_right,color: tTextBlue,size:isTab(context)? 30:20,))
            //      ],
            //    )
          ],
        ),
      ),
    );
  }
}
