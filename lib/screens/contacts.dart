import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_app/constants/app_colors.dart';

import 'package:portfolio_app/constants/text.dart';

import 'package:portfolio_app/widgets/contactbox.dart';

class Contacts extends StatelessWidget {
  const Contacts({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverAppBar(
          expandedHeight: size.height * 0.33,

          title: Text("Contact", style: Fonthelper.headLineTextsyle()),

          stretch: true,
          centerTitle: true,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            stretchModes: [StretchMode.blurBackground],
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset("assets/images/contact.png", fit: BoxFit.cover),

                //ahad ahmed
                Positioned(
                      top: size.height * 0.17,
                      left: size.width * 0.05,
                      child: Text(
                        "Let's Work\nTogether!",
                        style: GoogleFonts.akatab(
                          color: AppColors.main,
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                    )
                    .animate()
                    .fade(duration: 600.milliseconds)
                    .slideY(begin: .2, duration: 600.ms),

                //description
                Positioned(
                  top: size.height * 0.30,
                  left: size.width * 0.05,
                  child: AnimatedTextKit(
                    animatedTexts: [
                      TypewriterAnimatedText(
                        curve: Curves.easeIn,
                        cursor: " |",
                        "Feel free to reach out to me throught\n any of these platforms below.",
                        speed: Duration(milliseconds: 100),
                        textStyle: TextStyle(
                          color: Colors.white,

                          fontSize: 15,

                          fontWeight: FontWeight.w900,

                          //   letterSpacing: 1,
                        ),
                      ),
                    ],
                    totalRepeatCount: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
        //body
        SliverToBoxAdapter(
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: size.width * 0.05,
              vertical: size.width * 0.05,
            ),
            child: Column(
              children: [
                //what i do box
                Contactbox.aboutboxes(
                  "Email",
                  "abdul.ahad0511@gmail.com",
                  icons: Icons.email,
                ),
                SizedBox(height: 20),
                Contactbox.aboutboxes(
                  "Phone",
                  "+923273283288",
                  icons: Icons.phone,
                ),
                SizedBox(height: 20),
                Contactbox.aboutboxes(
                  "Linkldin",
                  "ahadahmed9980",
                  icons: Icons.analytics,
                ),
                SizedBox(height: 20),

                SizedBox(height: size.width * 0.07),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
