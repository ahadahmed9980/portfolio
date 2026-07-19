import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio_app/constants/app_colors.dart';
import 'package:portfolio_app/constants/text.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:portfolio_app/screens/contacts.dart';


class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverAppBar(
          expandedHeight: size.height * 0.43,

          stretch: true,
          centerTitle: true,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            stretchModes: [StretchMode.blurBackground],
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  "assets/images/background_home.png",
                  fit: BoxFit.cover,
                ),

                Positioned(
                  top: size.height * 0.12,
                  left: size.width * 0.05,
                  child: Text(
                    "Hi, I'am",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                //ahad ahmed
                Positioned(
                  top: size.height * 0.17,
                  left: size.width * 0.05,
                  child:
                      Text(
                            "Ahad Ahmed",
                            style: GoogleFonts.akatab(
                              color: AppColors.main,
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                            ),
                          )
                          .animate()
                          .fade(duration: 600.milliseconds)
                          .slideY(begin: .2, duration: 600.ms),
                ),
                //flutter dev
                Positioned(
                  top: size.height * 0.23,
                  left: size.width * 0.05,
                  child: Text.rich(
                    TextSpan(
                      text: 'Flutter',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: ' Developer',
                          style: TextStyle(color: AppColors.main, fontSize: 23),
                        ),
                      ],
                    ),
                  ),
                ),
                //description
                Positioned(
                  top: size.height * 0.30,
                  left: size.width * 0.05,
                  child: AnimatedTextKit(
                    animatedTexts: [
                      TypewriterAnimatedText(
                        curve: Curves.easeIn,
                        cursor: " |",
                        "I build beautiful, responsive\nand user-frienldy mobile\napplicatuion using flutter.",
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
                Positioned(
                  top: size.height * 0.40,
                  left: size.width * 0.05,
                  child: InkWell(
                    onTap: () => {
                      Get.to(Contacts(), transition: Transition.native),
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      alignment: Alignment.center,

                      height: size.height * 0.056,
                      width: size.width * 0.35,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "Contact Me",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          //   letterSpacing: 1,
                        ),
                      ),
                    ),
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
                Container(
                      height: size.height * 0.22,
                      width: size.width,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "What I Do",
                                style: Fonthelper.headLineTextsyle(),
                              ),
                              Text(
                                "</>",
                                style: Fonthelper.headLineTextsyle(
                                  color: AppColors.secondary,
                                ),
                              ),
                            ],
                          ),
                          //boxes
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Fonthelper.customboxes(
                                "Mobile App\nDevelopment",
                                icons: Icons.mobile_friendly,
                              ),
                              Container(
                                height: size.height * 0.08,
                                width: 2,
                                color: AppColors.secondary,
                              ),
                              Fonthelper.customboxes(
                                "UI/UX\nDesign",
                                icons: Icons.nat,
                              ),
                              Container(
                                height: size.height * 0.08,
                                width: 2,
                                color: AppColors.secondary,
                              ),
                              Fonthelper.customboxes(
                                "Problem\nSolving",
                                icons: Icons.settings,
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                    .animate(delay: 700.milliseconds)
                    .slideY(begin: .2, duration: 600.milliseconds),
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
                        )
                        .animate(delay: 800.milliseconds)
                        .slideY(begin: .2, duration: 600.milliseconds),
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
                              child: Image.asset("assets/images/firebase.png"),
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
                        )
                        .animate(delay: 900.milliseconds)
                        .slideY(begin: .2, duration: 600.milliseconds),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
