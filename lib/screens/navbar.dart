import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:portfolio_app/constants/app_colors.dart';
import 'package:portfolio_app/screens/aboutme.dart';
import 'package:portfolio_app/screens/contacts.dart';
import 'package:portfolio_app/screens/education.dart';
import 'package:portfolio_app/screens/home_page.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int selectedIndex = 0;

  final pages = [HomePage(), Aboutme(), Education(), Contacts()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: ConvexAppBar(
        backgroundColor: AppColors.primary,
        initialActiveIndex: selectedIndex,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: const [
          TabItem(icon: Icons.home, title: "Home"),
          TabItem(icon: Icons.person, title: "About"),
          TabItem(icon: Icons.school, title: "Education"),
          TabItem(icon: Icons.mail, title: "Contact"),
        ],
      ),
    );
  }
}
