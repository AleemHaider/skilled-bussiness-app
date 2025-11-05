import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/utils/app_colors.dart';
import 'package:skilled_business/views/responsive.dart';

import 'create_promotion.dart';

class Targeted_Promotion extends StatefulWidget {
  @override
  _Targeted_PromotionState createState() => _Targeted_PromotionState();
}

class _Targeted_PromotionState extends State<Targeted_Promotion> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leadingWidth: Responsive.isTablet(context) ? 120 : 56,
        leading: Padding(
          padding: EdgeInsets.only(left: Responsive.isTablet(context) ? 12 : 0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                Get.back();
              },
              child: CircleAvatar(
                backgroundColor: backButtonColor,
                child: Center(
                  child: Icon(
                    Icons.keyboard_arrow_left,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ),
          ),
        ),
        title: Text(
          "Targeted Promotions",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: Get.height * 0.07,
            ),
            SizedBox(
              height: Get.height * 0.03,
            ),
            Container(
              margin: EdgeInsets.symmetric(
                  horizontal:
                      Responsive.isTablet(context) ? Get.width * 0.15 : 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "What are targeted promotions?",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: Get.height * 0.025,
                  ),
                  Text(
                    "If you are looking for a larger reach, with a specific target audience, you can create a targeted     promotion. You just choose up to 5 tags from the following categories: age, gender, location and interests - to create a specific target audience and select a post to boost.",
                    style: TextStyle(height: 1.4),
                  ),
                  Divider(
                    thickness: 1.2,
                    color: Colors.grey.shade300,
                  ),
                  SizedBox(
                    height: Get.height * 0.025,
                  ),
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: double.infinity,
                          child: Center(
                              child: Text(
                            "Watch the following video to",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              letterSpacing: 0.1,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          )),
                        ),
                        Container(
                          width: double.infinity,
                          child: Center(
                            child: Text(
                              "find out more about targeted promotions",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                letterSpacing: 0.1,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ]),
                  SizedBox(
                    height: Get.height * 0.034,
                  ),
                  Stack(
                    children: [
                      Container(
                        height: Get.height * 0.25,
                        width: Get.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(
                            image:
                                AssetImage("assets/unsplash_wD1LRb9OeEo.png"),
                          ),
                        ),
                        child: Image.asset(
                          "assets/Group 12538 (1).png",
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: Get.height * 0.02,
                  ),
                  InkWell(
                    onTap: () {
                      Get.to(() => Create_Promotion());
                    },
                    child: Container(
                      height: Get.height * 0.09,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xffFBC799),
                      ),
                      child: Center(
                        child: Text(
                          "CONTINUE",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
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
