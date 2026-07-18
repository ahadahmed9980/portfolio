import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get_utils/src/extensions/num_extensions.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_app/constants/app_colors.dart';
import 'package:portfolio_app/constants/text.dart';

class Education extends StatelessWidget {
  const Education({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: size.height * 0.209,
            leading: const Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 25,
            ),
            title: Text("Education", style: Fonthelper.headLineTextsyle()),

            stretch: true,
            centerTitle: true,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: [StretchMode.blurBackground],
              background: Image.asset("assets/images/education.png"),
            ),
          ),
          //body
          SliverToBoxAdapter(
            child: Column(
              children: [
                //main column
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: size.width * 0.05,
                    vertical: size.width * 0.05,
                  ),
                  child: Column(
                    children: [
                      //what i do box
                      Container(
                        height: size.height * 0.18,
                        width: size.width,
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text("BS in SE",style: TextStyle(),)
                            
                          ],
                        ),
                      ),

                      SizedBox(height: size.width * 0.07),
                      Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                "Tech Stack",
                                style: Fonthelper.headLineTextsyle(),
                              ),
                              Text(""),
                              Text(""),
                            ],
                          ),
                          SizedBox(height: size.width * 0.07),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: AppColors.surface,
                                child: Image.asset("assets/images/dart.png"),
                              ),
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: AppColors.surface,
                                child: Image.asset("assets/images/github.png"),
                              ),
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: AppColors.surface,
                                child: Image.asset(
                                  "assets/images/firebase.png",
                                ),
                              ),
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: AppColors.surface,
                                child: Image.asset("assets/images/flutter.png"),
                              ),
                              CircleAvatar(
                                radius: 30,
                                backgroundColor: AppColors.surface,
                                child: Image.asset("assets/images/nodejs.png"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
