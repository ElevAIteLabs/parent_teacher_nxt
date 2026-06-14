import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalAppbar.dart';
import 'package:flutter/material.dart';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/views/homePage/components/assessmentCard.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import '../../../constants/constants.dart';
import '../../../responsive.dart';

class AssessmentPage extends StatelessWidget {
  final Map<String, dynamic> studentDetails;

  const AssessmentPage({Key? key, required this.studentDetails})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackgraundColor,
      appBar: globalAppBar(context, "Assessments".tr),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: AssessmentWidget(studentDetails: studentDetails),
        ),
      ),
    );
  }
}

class AssessmentWidget extends StatefulWidget {
  const AssessmentWidget({Key? key, required this.studentDetails})
      : super(key: key);
  final Map<String, dynamic> studentDetails;

  @override
  State<AssessmentWidget> createState() => _AssessmentWidgetState();
}

class _AssessmentWidgetState extends State<AssessmentWidget> {
  List<dynamic>? assessmentList; // Use List for better type safety
  String? resNok; // Nullable to check response status

  @override
  void initState() {
    super.initState();
    fetchAssessmentList();
  }

  Future<void> fetchAssessmentList() async {
    try {
      var response = await UserAPI().getUpcomingAssessmentList(
        context,
        widget.studentDetails['student_id'].toString(),
      );

      if (response != null && response['status'] == 'OK') {
        setState(() {
          assessmentList =
              response['details'] ?? []; // Ensure it's always a list
          print("ssssssssssssssssssssssssssssssssssssssssssss");
          print(assessmentList);
        });
      } else {
        setState(() {
          resNok = response?['status'] ?? 'NOK'; // Handle potential null
        });
      }
    } catch (e) {
      // Handle exceptions (network issues, etc.)
      setState(() {
        resNok = 'NOK';
      });
      print('Error fetching assessments: $e'); // Debugging purposes
    }
  }

  @override
  Widget build(BuildContext context) {
    if (resNok == 'NOK') {
      return _noAssessmentFound();
    } else if (assessmentList == null) {
      return _loadingIndicator();
    } else {
      return _buildAssessmentList();
    }
  }

  Widget _noAssessmentFound() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: tWhite,
        boxShadow: [tBoxShadow],
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: Colors.white),
      ),
      child: Column(
        children: [
          Text(
            'assessments'.tr,
            style: TextStyle(
              fontSize: isTab(context) ? 9.sp : 12.sp,
              color: tGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          Divider(color: tDivider, height: isTab(context) ? 3.h : 3.h),
          Text('No_assessment_found'.tr),
        ],
      ),
    );
  }

  Widget _loadingIndicator() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: CircularProgressIndicator(
            color: Colors.blue,
            // size: loaderWidth ,
          ),
        ),
      ],
    );
  }

  Widget _buildAssessmentList() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: tWhite,
        boxShadow: [tBoxShadow],
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: Colors.white),
      ),
      child: Column(
        children: [
          Text(
            'assessments'.tr,
            style: TextStyle(
              fontSize: isTab(context) ? 9.sp : 12.sp,
              color: tGray,
              fontWeight: FontWeight.w600,
            ),
          ),
          Divider(color: tDivider, height: isTab(context) ? 3.h : 3.h),
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: assessmentList!.length,
            itemBuilder: (context, index) {
              var upcomingAssessment = assessmentList![index];
              print(upcomingAssessment);

              print("ddddddddddddddddddddddddddddddddddddddddd");
              return AssessmentCard(upcomingAssessment: upcomingAssessment);
            },
            separatorBuilder: (context, index) {
              return Divider(
                  color: tDivider,
                  height: isTab(context) ? 3.h : 3.h,
                  thickness: 0.1.h);
            },
          ),
        ],
      ),
    );
  }
}
