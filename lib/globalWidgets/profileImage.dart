import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';

// ignore: must_be_immutable
class ProfileImage extends StatelessWidget {
  var imgUrl;
  var height;
  var borderColor;

  ProfileImage({
    Key? key,
    required this.imgUrl,
    required this.borderColor,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height == null
          ? isTab(context)
              ? 4.h
              : 9.h
          : height,
      width: height == null
          ? isTab(context)
              ? 4.h
              : 9.h
          : height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: CachedNetworkImage(
        imageUrl: imgUrl,
        imageBuilder: (context, imageProvider) => Container(
          height: height == null ? 7.h : height,
          width: height == null ? 7.h : height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
          ),
        ),
        placeholder: (context, url) => Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: 100.0,
            height: 100.0,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        errorWidget: (context, url, error) => ClipOval(
          child:
          
           Image.network(
            'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_960_720.png',
          ),
        ),
        // fit: BoxFit.fill,
      ),
    );
  }
}
