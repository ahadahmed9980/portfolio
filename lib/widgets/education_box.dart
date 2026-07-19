import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio_app/constants/app_colors.dart';
import 'package:portfolio_app/constants/text.dart';

class EducationBox {
  static educationboxes(
    String degree,
    String school,
    String year,
    String grade,
  ) {
    return Container(
          //height: size.height * 0.18,
          width: double.infinity,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(degree, style: Fonthelper.headLineTextsyle()),
              SizedBox(height: 10),

              Text(school, style: Fonthelper.normalTextstyle()),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 25,
                    alignment: Alignment.center,

                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Text(year, style: TextStyle(color: Colors.white)),
                  ),
                  Text(grade, style: Fonthelper.headLineTextsyle()),
                ],
              ),
            ],
          ),
        )
        .animate()
        .fade(duration: 600.milliseconds)
        .slideY(begin: .1, duration: 600.ms);
    ;
  }
}
