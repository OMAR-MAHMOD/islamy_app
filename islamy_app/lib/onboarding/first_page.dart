import 'package:flutter/material.dart';
import 'package:islamy_app/onboarding/second.dart';
 
class FirstPage extends StatelessWidget {
  static const String rout = "/first";
  const FirstPage({super.key});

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
            Image.asset(
              "assets/images/hello_frame.png",
              width: 398,
              height: 415,
            ),
            SizedBox(height: 30),
            Center(
              child: Text(
                "Welcome To Islami App",
                style: TextStyle(
                  fontFamily: "Janna",
                  color: Color(0xffE2BE7F),
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SecondScreen()),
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
