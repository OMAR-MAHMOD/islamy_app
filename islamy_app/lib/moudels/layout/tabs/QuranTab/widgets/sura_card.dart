import 'package:flutter/material.dart';
import 'package:islamy_app/core/app_consts/app_const.dart';
import 'package:islamy_app/model/sura.dart';

class SuraCard extends StatelessWidget {
  final Sura sura;
  const SuraCard({super.key, required this.sura});

  get index => null;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/Vector.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Text(
              sura.id.toString(),
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sura.englishQuranSurahs,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  sura.AyaNumber,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Text(
            sura.arabicAuranSuras,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
