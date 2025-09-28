import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islamy_app/core/theme/app_colors.dart';
import 'package:islamy_app/moudels/layout/tabs/HadethTab/hadeth.dart';
import 'package:islamy_app/moudels/layout/tabs/QuranTab/quran.dart';
import 'package:islamy_app/moudels/layout/tabs/RadioTab/radio.dart';
import 'package:islamy_app/moudels/layout/tabs/SebhaTab/sebha.dart';
import 'package:islamy_app/moudels/layout/tabs/TimeTab/timer.dart';

class Home extends StatefulWidget {
  static const String route = 'home';
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;
  List<Widget> taps = [Quran(), Hadeth(), Sebha(), RadioScreen(), Timer()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade100,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        backgroundColor: AppColors.gold,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.white,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/images/quran_bg.svg"),
            label: "Quran",
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(66),
              ),
              child: SvgPicture.asset(
                "assets/images/quran_bg.svg",
                colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              ),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/images/hadeith.svg"),
            label: "Hadeith",
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(66),
              ),
              child: SvgPicture.asset(
                "assets/images/hadeith.svg",
                colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              ),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/images/ic_sebha.svg"),
            label: "Sebha",
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(66),
              ),
              child: SvgPicture.asset(
                "assets/images/ic_sebha.svg",
                colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              ),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/images/ic_radio.svg"),
            label: "Radio",
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(66),
              ),
              child: SvgPicture.asset(
                "assets/images/ic_radio.svg",
                colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              ),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/images/ic_time.svg"),
            label: "Time",
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(66),
              ),
              child: SvgPicture.asset(
                "assets/images/ic_time.svg",
                colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              ),
            ),
          ),
        ],
      ),
      body: taps[currentIndex],
    );
  }
}
