import 'package:flutter/material.dart';

class GlobalSnackBar {
  static showSnackBar(context, title) {
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(title),
    ));
  }
}
