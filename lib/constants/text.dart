import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:portfolio_app/constants/app_colors.dart';

class Fonthelper {
  static TextStyle headLineTextsyle({
    FontWeight? fonts,
    Color? color,
    double? fontsize,
  }) {
    return TextStyle(
      color: color ?? Colors.white,
      fontSize: fontsize ?? 20,
      fontWeight: fonts ?? FontWeight.w900,
      letterSpacing: 1,
    );
  }

  static TextStyle normalTextstyle({
    FontWeight? fonts,
    Color? color,
    double? fontsize,
  }) {
    return TextStyle(
      color: color ?? Colors.white,
      fontSize: fontsize ?? 15,
      fontWeight: fonts ?? FontWeight.w500,
      letterSpacing: 1,
    );
  }

  static customboxes(String text, {IconData? icons}) {
    return Container(
      height: 90,
      alignment: Alignment.center,
      padding: EdgeInsets.only(right: 5),
      margin: EdgeInsets.only(top: 30),
      decoration: BoxDecoration(
        // border: Border(right: BorderSide(color: AppColors.secondary)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(icons, color: AppColors.secondary, size: 40),
          SizedBox(height: 5),
          Text(text, style: Fonthelper.normalTextstyle()),
        ],
      ),
    );
  }
}
