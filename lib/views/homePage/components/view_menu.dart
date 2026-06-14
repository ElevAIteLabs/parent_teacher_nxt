import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:sizer/sizer.dart';

import '../../../constants/imageConstant.dart';
import '../../../constants/teacherConstants/constants.dart';

class ViewMenu extends StatefulWidget {
  final img;
  const ViewMenu({Key? key, this.img}) : super(key: key);

  @override
  State<ViewMenu> createState() => _ViewMenuState();
}

class _ViewMenuState extends State<ViewMenu> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        centerTitle: true,
        elevation: 2,
        backgroundColor: tWhite,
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
        title: Text(
          'Menu'.tr,
          style: TextStyle(
              color: tBlack,
              fontSize: isTab(context) ? 10.sp : 15.sp,
              fontWeight: FontWeight.w600),
        ),
      ),
      body: Container(
        constraints: BoxConstraints.expand(),
        child: InteractiveViewer(
          panEnabled: true, // Set to false if you don't want panning
          boundaryMargin: EdgeInsets.all(0.0),
          minScale: 0.1,
          maxScale: 5.5,
          child: Image.network(
            widget.img,
            fit: BoxFit.contain, // Adjust the fit according to your needs
          ),
        ),
      ),
    );
  }
}
