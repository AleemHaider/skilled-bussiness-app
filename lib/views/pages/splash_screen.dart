import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/controllers/navigation_controller.dart';
import 'package:skilled_business/views/pages/onboarding/onboarding.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    final controller = Get.put(NavController());

    Timer(const Duration(seconds: 2), () {
      Navigator.push(
          context, MaterialPageRoute(builder: (c) => const OnboardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff42557D),
      body: Center(
        child: SizedBox(
          height: 150,
          width: 150,
          child: Image.asset("assets/skilldlogo.png"),
        ),
      ),
    );
  }
}
