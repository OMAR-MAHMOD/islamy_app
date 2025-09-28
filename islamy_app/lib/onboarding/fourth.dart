import 'package:flutter/material.dart';
import 'package:islamy_app/onboarding/five_page.dart';
import 'package:islamy_app/onboarding/third.dart'; 

class FourthPage extends StatelessWidget {
  static const String rout = "/FourthPage";
  const FourthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              "assets/images/img_header.png",
              width: 271,
              height: 171,
            ),
            SizedBox(height: 20),
            Image.asset("assets/images/doaa.png", width: 398, height: 415),
            SizedBox(height: 30),
            Center(
              child: Text(
                "Bearish",
                style: TextStyle(
                  fontFamily: "Janna",
                  color: Color(0xffE2BE7F),
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Center(
                child: Text(
                  "Praise The Name Of Your Load ,The Most Height",
                  style: TextStyle(
                    fontFamily: "Janna",
                    color: Color(0xffE2BE7F),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ThirdPage()),
                      );
                    },
                    child: Text(
                      "Back",
                      style: TextStyle(
                        fontFamily: "Janna",
                        color: Color(0xffE2BE7F),
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FivePage()),
                      );
                    },
                    child: Text(
                      "Next",
                      style: TextStyle(
                        fontFamily: "Janna",
                        color: Color(0xffE2BE7F),
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
