import 'package:flutter/material.dart';
import 'package:portfolio_app/constants/app_colors.dart';
import 'package:portfolio_app/constants/text.dart';

class Aboutmebox {
  static aboutboxes(
    String mainheading,
    String description, {
    IconData? icons,
  }) {
    return SliverToBoxAdapter(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(0.04)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.25),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.secondary,
                    shape: BoxShape.circle,
                  ),
                  child:  Icon(
                    icons,
                    color: Colors.white,
                    size: 22,
                  ),
                ),

                SizedBox(width: 12),

                Text(
                  mainheading,
                  style: Fonthelper.headLineTextsyle(),
                ),
              ],
            ),

            SizedBox(height: 18),

            Text(
              description,
              style: Fonthelper.normalTextstyle(),
            ),
          ],
        ),
      ),
    );
  }
}
