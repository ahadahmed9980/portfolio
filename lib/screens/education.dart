import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get_utils/src/extensions/num_extensions.dart';

import 'package:portfolio_app/constants/text.dart';

import 'package:portfolio_app/widgets/education_box.dart';

class Education extends StatelessWidget {
  const Education({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: size.height * 0.17,

          title: Text("Education", style: Fonthelper.headLineTextsyle()),

          stretch: true,
          centerTitle: true,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            stretchModes: [StretchMode.zoomBackground],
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
                    SizedBox(height: 15),
                    EducationBox.educationboxes(
                      "Matriculation\n(Science)",
                      "Unique School",
                      " 2020-2022 ",
                      "Grade A ",
                    ),
                    SizedBox(height: 15),
                    EducationBox.educationboxes(
                      "FSc (Pre-Engineering)",
                      "Unique College",
                      " 2022-2024 ",
                      "Grade B+",
                    ),
                    SizedBox(height: 15),
                    EducationBox.educationboxes(
                      "BS in Software\nEngierring",
                      "Minhaj University, Lahore",
                      " 2024-2028 ",
                      "4th Sem",
                    ),
                    SizedBox(height: 15),
                       EducationBox.educationboxes(
                        "BS in Software\nEngierring",
                        "Minhaj University, Lahore",
                        " 2024-2028 ",
                        "4th Sem",
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
