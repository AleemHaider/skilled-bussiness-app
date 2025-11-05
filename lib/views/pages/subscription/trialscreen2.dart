import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/app_colors.dart';
import 'subscriptionplans.dart';

class TrialScreen2 extends StatefulWidget {
  const TrialScreen2({Key? key}) : super(key: key);

  @override
  _TrialScreen2State createState() => _TrialScreen2State();
}

class _TrialScreen2State extends State<TrialScreen2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 4,
              child: Container(
                alignment: Alignment.bottomCenter,
                margin: EdgeInsets.only(
                  left: Get.width * 0.22,
                  top: Get.height * 0.05,
                ),
                child: Image.asset('assets/img_7.png'),
              ),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  "Start Your Subscription",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: Get.height * 0.033,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.only(left: 16, right: 16),
                child: Text(
                  'If you would like to upgrade, choose a subacription ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: Get.height * 0.018,
                    color: textcolor,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: MaterialButton(
                  onPressed: () {
                    Get.to(
                      () => SubscriptionPlans(),
                    );
                  },
                  minWidth: double.infinity,
                  height: Get.height * 0.08,
                  color: buttoncolor,
                  visualDensity: VisualDensity.compact,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'SELECT PLAN',
                    style: TextStyle(
                      fontSize: Get.height * 0.022,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
