import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_app/constants/app_colors.dart';
import 'package:portfolio_app/constants/text.dart';
import 'package:portfolio_app/widgets/aboutmebox.dart';

class Aboutme extends StatelessWidget {
  const Aboutme({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: size.height * 0.3,
            backgroundColor: AppColors.aboutme,
            leading: const Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 25,
            ),
            title: Text("About Me", style: Fonthelper.headLineTextsyle()),
            stretch: true,
            centerTitle: true,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment.topCenter,
                        radius: 1.8,
                        colors: [
                          Color.fromARGB(255, 20, 37, 84),
                          Color.fromARGB(255, 7, 17, 38),
                          Color.fromARGB(255, 12, 31, 76),
                        ],
                      ),
                    ),
                  ),
                  Positioned(top: 40, left: 40, child: dot(5)),
                  Positioned(top: 70, right: 60, child: dot(7)),
                  Positioned(bottom: 60, left: 80, child: dot(5)),
                  Positioned(bottom: 80, right: 50, child: dot(6)),
                  Positioned(
                    bottom: 30,
                    right: size.width*0.3,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primary,
                            width: 4,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.secondary.withOpacity(0.35),
                              blurRadius: 18,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF7A73FF),
                              width: 2,
                            ),
                          ),
                          child:  CircleAvatar(
                            radius: 65,
                            backgroundImage: AssetImage("assets/images/github.png"),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Aboutmebox.aboutboxes(
            "Personal Description",
            "I'm Ahad Ahmed, a passionate Flutter Developer who loves building cross-platform mobile applications with clean code and elegant UI.",
            icons: Icons.person,
          ),
          Aboutmebox.aboutboxes(
            "Career Objective",
            "To work in a dynamic environment where I can utilize my skills in Flutter development and continuously learn to deliver innovative solutions",
            icons: Icons.add,
          ),
           Aboutmebox.aboutboxes(
            "Short Biography",
            "I am currently pursuing my Bachelor's degree in Software Engineering. I enjoy turning ideas into real-world applications and constantly exploring new technologies to enhance my skills.",
            icons: Icons.add,
          ),
        ],
      ),
    );
  }
}

Widget dot(double size) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: Colors.deepPurpleAccent,
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: Colors.deepPurpleAccent.withOpacity(.7),
          blurRadius: 8,
        ),
      ],
    ),
  );
}
