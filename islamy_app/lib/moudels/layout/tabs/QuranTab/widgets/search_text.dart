import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islamy_app/core/theme/app_colors.dart';

class SearchText extends StatelessWidget {
  final TextEditingController controller;
  const SearchText({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      cursorColor: AppColors.white,
      style: TextStyle(color: AppColors.white),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(width: 1, color: AppColors.gold),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(width: 1, color: AppColors.gold),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(width: 1, color: AppColors.gold),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(width: 1, color: AppColors.gold),
        ),
        filled: true,
        fillColor: AppColors.black.withValues(alpha: 0.7),
        hintText: "Sura Name",
        hintStyle: TextStyle(color: Colors.white),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SvgPicture.asset(
            "assets/images/quran_bg.svg",
            colorFilter: ColorFilter.mode(AppColors.gold, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}
