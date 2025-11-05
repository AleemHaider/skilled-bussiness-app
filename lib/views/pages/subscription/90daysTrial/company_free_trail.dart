import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skilled_business/views/pages/subscription/subscriptionplans.dart';
import 'package:skilled_business/views/widgets/custom_button.dart';

import '../../../../utils/app_colors.dart';

class CompanyFreeTrail extends StatefulWidget {
  const CompanyFreeTrail({Key? key}) : super(key: key);

  @override
  _CompanyFreeTrailState createState() => _CompanyFreeTrailState();
}

class _CompanyFreeTrailState extends State<CompanyFreeTrail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                margin: EdgeInsets.only(left: Get.width * 0.25),
                width: Get.width,
                // color: Colors.amber,
                alignment: Alignment.bottomCenter,
                child: Image.asset(
                  'assets/img_7.png',
                  height: Get.height * 0.37,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.topCenter,
                margin: EdgeInsets.only(
                  right: 15,
                  left: 15,
                ),
                child: Text(
                  'Would you like to change your subscription?',
                  style: GoogleFonts.manrope(
                    fontSize: Get.height * 0.03,
                    color: grey900,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.topCenter,
                margin: const EdgeInsets.only(right: 15, left: 15),
                child: Text(
                  'If you’re looking to keep advertising with us, but change your subscription, select your plan below.',
                  style: TextStyle(
                      fontSize: Get.height * 0.017,
                      color: grey800,
                      fontWeight: FontWeight.w400),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                left: 15,
                right: 15,
              ),
              child: CustomButton(
                text: "GET STARTED",
                funct: () {
                  Get.to(
                    () => SubscriptionPlans(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
