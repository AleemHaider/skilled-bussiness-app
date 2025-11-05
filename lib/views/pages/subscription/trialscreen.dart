import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/pages/bottom_navigation/bottom_navigation.dart';
import 'package:skilled_business/views/responsive.dart';

import '../../../utils/app_colors.dart';

class Trialscreen extends StatefulWidget {
  const Trialscreen({Key? key}) : super(key: key);

  @override
  _TrialscreenState createState() => _TrialscreenState();
}

class _TrialscreenState extends State<Trialscreen> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              top: Responsive.isTablet(context) ? Get.width * 0.06 : 0,
              right: Responsive.isTablet(context) ? Get.width * 0.12 : 0,
              left: Responsive.isTablet(context) ? Get.width * 0.025 : 0,
              bottom: Responsive.isTablet(context) ? Get.width * 0.125 : 0,
            ),
            child: Column(
              children: [
                Expanded(
                  flex: 4,
                  child: Container(
                    margin: EdgeInsets.only(
                      left: Get.width * 0.2,
                      top: Get.height * 0.05,
                    ),
                    alignment: Alignment.bottomCenter,
                    child: Image.asset(
                      'assets/girl.png',
                      // height: Get.height * 0.3,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    alignment: Alignment.bottomCenter,
                    child: Text(
                      "Your Free Trial Has Ended",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: Get.height * 0.035,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    child: Text(
                      'Thanks for trying out Skilld‘s Enterprise Package for 90 days. Your subsciption plan has automatically been switched to BASIC. You will lose advertising benefits, SEO and you will no longer be able to have your website linked and your content will no longer be shown on the discover page.',
                      style: TextStyle(
                          fontSize: 14,
                          color: textcolor,
                          fontWeight: FontWeight.w400),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    alignment: Alignment.topCenter,
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    child: MaterialButton(
                      onPressed: () {
                        Get.offAll(BottomNavigation());
                      },
                      minWidth: double.infinity,
                      height: Get.height * 0.09,
                      color: buttoncolor,
                      visualDensity: VisualDensity.compact,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'CONTINUE',
                        style: TextStyle(fontSize: Get.height * 0.025),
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
