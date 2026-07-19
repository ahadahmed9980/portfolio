import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio_app/constants/app_colors.dart';
import 'package:portfolio_app/constants/text.dart';

class Contactbox {
  static aboutboxes(String mainheading, String description, {IconData? icons}) {
    return Container(
      // height: size.height * 0.1,
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.2),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon Box
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: AppColors.textSecondary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icons, color: AppColors.primary, size: 30),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(mainheading, style: Fonthelper.headLineTextsyle()),
                SizedBox(height: 4),
                Text(description, style: Fonthelper.normalTextstyle()),
              ],
            ),
          ),
        ],
      ),
    ).animate()
        .fade(duration: 600.milliseconds)
        .slideY(begin: .1, duration: 600.ms);;
  }
}
