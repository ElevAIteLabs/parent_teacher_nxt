import 'package:flutter/material.dart';
import '../../constants/teacherConstants/constants.dart';
import '../../constants/teacherConstants/imageConstant.dart';
import '../../globalFuctions/globalFunctions.dart';
import 'components/child_assessment_body.dart';

class ChildAssessment extends StatelessWidget {
  const ChildAssessment({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackgraundColor,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        backgroundColor: Colors.white,
        centerTitle: false,
        // leadingWidth: 25,
        elevation: 0,
        titleSpacing: 0,
        title: Text(
          "Create Child Assessment ",
          style: TextStyle(color: tBlack, fontWeight: FontWeight.w600),
        ),

        leading: GestureDetector(
          onTap: () {
            Estu.navigateBack(context);
          },
          child: Container(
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
      body: ChildAssessmentBody(),
    );
  }
}
