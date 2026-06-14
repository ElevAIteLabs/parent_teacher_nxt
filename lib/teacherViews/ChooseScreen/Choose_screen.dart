
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:flutter/material.dart';

import 'components/choose_screen_body.dart';


class ChooseScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: tWhite,
        body: Container(
          child: 
          ChooseScreenBody()),
      ),
    );
  }
}
    