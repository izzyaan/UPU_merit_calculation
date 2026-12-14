import 'dart:async';

import 'package:flutter/material.dart';
import 'choose_qualification.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 5), () {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => ChooseQualification()));
    });
  }

  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6A3FA6), Color(0xFF130B2B)])),
      child: Center(
        child: Image.asset(
          'assets/images/uitmLogo.png',
          width: 265.0,
          height: 112.0,
        ),
      ),
    );
  }
}
