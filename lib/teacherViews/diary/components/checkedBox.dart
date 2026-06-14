import 'package:flutter/material.dart';

import '../../../constants/constants.dart';
import '../../../responsive.dart';

class checkedBox extends StatefulWidget {
  const checkedBox({Key? key}) : super(key: key);

  @override
  State<checkedBox> createState() => _checkedBoxState();
}

class _checkedBoxState extends State<checkedBox> {
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 1.3,
      child: Checkbox(
        side: MaterialStateBorderSide.resolveWith(
          (Set<MaterialState> states) {
            if (states.contains(MaterialState.selected)) {
              return BorderSide(
                  width: isTab(context) ? 1.5 : 1.5, color: tPrimaryColor);
            }
            return BorderSide(
                width: isTab(context) ? 1.5 : 1.5, color: tPrimaryColor);
          },
        ),
        checkColor: tPrimaryColor,
        activeColor: tWhite,
        shape: RoundedRectangleBorder(),
        value: isChecked,
        onChanged: (bool? value) {
          setState(() {
            isChecked = value!;
          });
        },
      ),
    );
  }
}
