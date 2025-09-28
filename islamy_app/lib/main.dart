import 'package:flutter/material.dart';
import 'package:islamy_app/moudels/layout/home.dart';
import 'package:islamy_app/moudels/layout/tabs/SebhaTab/sebha.dart';
import 'package:islamy_app/onboarding/first_page.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: FirstPage());
  }
}
