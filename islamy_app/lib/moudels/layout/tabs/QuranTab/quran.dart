import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islamy_app/core/app_consts/app_const.dart';
import 'package:islamy_app/core/theme/app_colors.dart';
import 'package:islamy_app/model/sura.dart';
import 'package:islamy_app/moudels/layout/tabs/QuranTab/widgets/search_text.dart';
import 'package:islamy_app/moudels/layout/tabs/QuranTab/widgets/sura_card.dart';

class Quran extends StatelessWidget {
  const Quran({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/home_bg.png"),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset("assets/images/img_header.png")),
                SizedBox(height: 20),
                // SearchText(),
                SizedBox(height: 20),
                Text(
                  "Sura List",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Expanded(
                  child: ListView.separated(
                    separatorBuilder: (_, index) =>
                        Divider(indent: 20, endIndent: 20),
                    itemCount: arabicAuranSuras.length,
                    itemBuilder: (_, index) => SuraCard(
                      sura: Sura(
                        id: index + 1,
                        arabicAuranSuras: arabicAuranSuras[index],
                        englishQuranSurahs: englishQuranSurahs[index],
                        AyaNumber: AyaNumber[index],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
