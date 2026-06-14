import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/skill_tyro/componants/secureScreen.dart';
import 'package:NXT_School_managment_teacher_parent/views/skill_tyro/componants/skilltyro_Congratulations_Screen.dart';
import 'package:NXT_School_managment_teacher_parent/views/skill_tyro/skill_tyro_homepage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
// ignore_for_file: must_be_immutable
import 'package:percent_indicator/percent_indicator.dart';
import 'dart:developer';
import 'dart:async';
import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../../api_services/SkilltyroApiServices/skillTyroApiServices.dart';
import '../../../api_services/SkilltyroApiServices/skilltyroConstants.dart';
import '../../../globalWidgets/grasiant_color_text.dart';
import '../../../globalWidgets/teacherGlobalWidgets/snackBar.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({
    Key? key,
    required this.onlineassismentId,
    this.lastquestionId,
    this.subjectName,
    this.studntDetails,
  }) : super(key: key);
  final String onlineassismentId;
  final String? lastquestionId;
  final String? subjectName;
  final studntDetails;

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final TextEditingController _paragraphController = TextEditingController();
  bool _isUserExited = false;
  int _remainingTime = 3330;
  Timer? _timer;
  int? _selectedAnswer;
  Map<String, dynamic>? currentQuestion;
  bool _isLoading = true;
  bool _isSubmitting = false;
  bool _isSubm = false;
  String? _currentQuestionId;

  @override
  void initState() {
    super.initState();
    //  SecureScreen.enableSecureScreen(); // Enable secure mode
    _currentQuestionId = widget.lastquestionId;
    _fetchQuestion();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime > 0) {
        setState(() => _remainingTime--);
      } else {
        _timer?.cancel();
        if (!_isUserExited && mounted) {
          // Add condition check
          _showTimeUpDialog();
        }
      }
    });
  }

  Future<void> _fetchQuestion() async {
    setState(() => _isLoading = true);

    try {
      final res = await SkillTyroApi().onlineassismentquetion(
        context,
        widget.onlineassismentId,
        _currentQuestionId!,
      );

      if (res['status'] == 'OK' && mounted) {
        setState(() {
          currentQuestion = res['question'];
          _currentQuestionId = currentQuestion?['id'].toString();
          _selectedAnswer = null;
          _paragraphController.clear();
        });
      } else if (mounted) {
        _showCompletionDialog();
      

      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<bool> _onWillPop() async {
    if (_isSubmitting) return false;
    final shouldExit = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Exit Quiz?'),
            content: Text(
                'Are you sure you want to exit? Your progress may be lost.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text('No'),
              ),
              TextButton(
                onPressed: () {
                  setState(() => _isUserExited = true);
                  Navigator.of(context).pop(true);
                },
                child: Text('Yes'),
              ),
            ],
          ),
        ) ??
        false;

    return shouldExit;
  }

  Future<void> _handleNextQuestion() async {
    if (_isSubmitting) return;

    setState(() => _isSubmitting = true);

    // Add your answer submission logic here
    // await _submitAnswer();

    if (mounted) {
      await _fetchQuestion();
      setState(() => _isSubmitting = false);
    }
  }

  void _showCompletionDialog() {
    _isUserExited = true; // Mark as exited
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Quiz Complete!"),
        content: Text("You've answered all questions."),
        actions: [
          TextButton(
            onPressed: () {
              Estu.navigateTo(
                  context,
                  Estu.navigateTo(context, SkillTyroCongratulationsScreen(
 
                    studntDetails: widget.studntDetails,
                    onlineassismentId: widget.onlineassismentId,
                    subjectName: widget.subjectName,
                  ))
                  
                  );
              // Estu.navigateTo(
              //     context,
              //     SkillTyroHomepageScreen(
              //       studntDetails: widget.studntDetails,
              //     )
                  
              //     );
            },
            child: Text("OK"),
          )
        ],
      ),
    );
  }

  void _showTimeUpDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text("Time's Up!"),
        content: Text("The allocated time for this quiz has expired."),
        actions: [
          TextButton(
            onPressed: () {
              Estu.navigateTo(
                  context,
                  SkillTyroHomepageScreen(
                    studntDetails: widget.studntDetails,
                  ));
            },
            child: Text("OK"),
          )
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }

  @override
  void dispose() {
    _isUserExited = true; // Mark as exited
    _timer?.cancel();
    _paragraphController.dispose();
    // SecureScreen.disableSecureScreen();
    super.dispose();
  }

  Widget _buildAnswerOptions() {
    if (currentQuestion!["type"] == TYPE_TEXT) {
      return TextField(
        controller: _paragraphController,
        maxLines: 8,
        decoration: InputDecoration(
          hintText: 'Type Your Answer Here......',
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(12.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(12.0),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(12.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(12.0),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: currentQuestion!["options"].length,
      itemBuilder: (context, index) {
        final option = currentQuestion!["options"][index];
        return _buildOptionCard(index, option);
      },
    );
  }

  Widget _buildOptionCard(int index, Map<String, dynamic> option) {
// Add 1 to index to make selection start from 1
    final displayIndex = index + 1;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedAnswer = displayIndex); // Store 1-based index
        print(
            "Selected Option: ${option["option_text"]} (Index: $displayIndex)");
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          gradient: _selectedAnswer == displayIndex
              ? LinearGradient(
                  colors: [
                    Color(0XFF3A86FF),
                    Color(0XFF06D6A0),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color:
              _selectedAnswer == displayIndex ? Colors.blue[100] : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _selectedAnswer == displayIndex ? Colors.blue : Colors.grey,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: _selectedAnswer == displayIndex
                    ? Colors.blue
                    : Colors.grey[200],
              ),
              child: Text(
                String.fromCharCode(65 + index), // Keep letters starting from A
                style: TextStyle(
                  color: _selectedAnswer == displayIndex
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                option["option_text"].toString(),
                style: GoogleFonts.mulish(
                  fontWeight: FontWeight.w600,
                  fontSize: isTab(context) ? 10.sp : 12.sp,
                  color: _selectedAnswer == displayIndex
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        // Add this widget
        onWillPop: _onWillPop,
        child: Scaffold(
          backgroundColor: Color(0XFFFCF6F4),
          appBar: AppBar(
            backgroundColor: Color(0XFFFCF6F4),
             automaticallyImplyLeading: false,
            // leading: IconButton(
            //   onPressed: () {
            //     Navigator.pop(context);
            //   },
            //   icon: Container(
            //       // margin: EdgeInsets.all(12),
            //       decoration: BoxDecoration(
            //         borderRadius: BorderRadius.circular(4),
            //       ),
            //       child: Image.asset(
            //         Images.ARROWLEFT,
            //         scale: 4,
            //         color: tPrimaryColor,
            //       )),
            // ),
            // leading: IconButton(
            //   icon: Icon(Icons.arrow_back),
            //   onPressed: () => Navigator.pop(context),
            // ),
            // title: Text(
            //   widget.subjectName.toString(),
            //   style: TextStyle(
            //       fontSize: isTab(context) ? 10.sp : 12.sp,
            //       fontWeight: FontWeight.w600),
            // ),
            // title: Text("Quiz: ${widget.onlineassismentId}"),
            actions: [
              _buildTimer(),
            ],
          ),
          body: _isLoading
              ? _buildLoadingShimmer()
              : Column(
                  children: [
                    // _buildQuizHeader(),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 12),
                                margin: EdgeInsets.symmetric(horizontal: 0),
                                // decoration: BoxDecoration(
                                //   color: tWhite,
                                //   boxShadow: [
                                //     BoxShadow(
                                //       color: Color(0x14020911),
                                //       blurRadius: 3,
                                //       offset: Offset(0, 1),
                                //       spreadRadius: 0,
                                //     )
                                //   ],
                                //   borderRadius: BorderRadius.circular(12),
                                // ),
                                child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            widget.subjectName.toString(),
                                            style: GoogleFonts.amaranth(
                                                color: tBlack,
                                                fontSize: isTab(context)
                                                    ? 12.sp
                                                    : 15.sp,
                                                fontWeight: FontWeight.w500),
                                          ),
                                          SizedBox(
                                            height: 1.h,
                                          ),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons
                                                    .auto_awesome_mosaic_rounded,
                                                size: 15,
                                                color: Color(0XFFFF006E),
                                              ),
                                              Text(
                                                ' Total Questions : ',
                                                style: GoogleFonts
                                                    .wixMadeforDisplay(
                                                  color: tGray,
                                                  fontSize: isTab(context)
                                                      ? 8.sp
                                                      : 9.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              Text(
                                                '20',
                                                style: GoogleFonts
                                                    .wixMadeforDisplay(
                                                  color: tBlack,
                                                  fontSize: isTab(context)
                                                      ? 8.sp
                                                      : 9.sp,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ])),
                            SizedBox(
                              height: 1.h,
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 10),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: tWhite,
                                  boxShadow: [tBoxShadow]),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Questions',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.purple,
                                    ),
                                  ),
                                  // Text(
                                  //   'Question ${currentQuestion!["Id"]}',
                                  //   style: TextStyle(
                                  //     fontSize: 20,
                                  //     fontWeight: FontWeight.bold,
                                  //     color: Colors.purple,
                                  //   ),
                                  // ),
                                  SizedBox(height: 16),
                                  Text(
                                    currentQuestion!["question_text"],
                                    style: TextStyle(fontSize: 18),
                                  ),
                                  SizedBox(height: 10),
                                  _buildAnswerOptions(),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    _buildNextButton(),
                  ],
                ),
        ));
  }

  Widget _buildLoadingShimmer() {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          margin: EdgeInsets.only(bottom: 16),
          height: 100,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  Widget _buildQuizHeader() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildInfoItem(Icons.format_list_numbered,
              currentQuestion!["question_text"], ""),
          // _buildInfoItem(Icons.score, "Score", "100 pts"),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: Colors.grey)),
            Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  Widget _buildTimer() {
    return Container(
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0XFF3A86FF),
            Color(0XFF06D6A0),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        // color: Colors.blue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.timelapse_rounded, color: Colors.white),
          SizedBox(width: 8),
          Text(
            _formatTime(_remainingTime),
            style: GoogleFonts.mulish(
                fontWeight: FontWeight.w600,
                fontSize: isTab(context) ? 8.sp : 10.sp,
                color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    return Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: _isSubm
              ? null // Disable button while submitting
              : () async {
                  setState(() {
                    _isSubm = true;
                  });

                  Map<String, String> params = {
                    'student_id': widget.studntDetails['student_id'].toString(),
                    'question_id': currentQuestion!["id"].toString(),
                    'option_id': (_selectedAnswer ?? 0).toString(),
                    'answer_text': _paragraphController.text.toString(),
                    'start_time': _remainingTime.toString(),
                  };

                  log(params.toString());

                  var res = await SkillTyroApi().onlineassismentanswer(
                    context,
                    params['student_id']!,
                    params['question_id']!,
                    params['option_id']!,
                    params['answer_text']!,
                    params['start_time']!,
                  );

                  log('res>>> $res');

                  if (res['status'] == "OK") {
                    GlobalSnackBar.showSnackBar(
                        context, 'Successfully submitted');
                    _handleNextQuestion();
                  } else {
                    GlobalSnackBar.showSnackBar(context, 'Submission Failed!');
                  }

                  setState(() {
                    _isSubm = false;
                  });
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromARGB(255, 56, 180, 247),
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: _isSubm
              ? SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Next Question',
                        style: TextStyle(color: Colors.white)),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
        ));
  }
}
