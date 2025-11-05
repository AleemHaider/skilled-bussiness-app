import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/controllers/navigation_controller.dart';

class Promotion_Thankyou extends StatefulWidget {
  @override
  _Promotion_ThankyouState createState() => _Promotion_ThankyouState();
}

class _Promotion_ThankyouState extends State<Promotion_Thankyou> {
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final NavController controller = Get.find();
        controller.updateSubscriptionIndex(controller.subscriptionIndex - 1);

        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: isLoading
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: Get.height * 0.12,
                      ),
                      Text(
                        "Subscription Confirmed ",
                        style: TextStyle(
                            fontSize: Get.height * 0.033,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: Get.height * 0.075),
                      Container(
                        margin: EdgeInsets.only(left: Get.width * 0.18),
                        child: Image.asset(
                          "assets/Order Confirmation_Outline 2.png",
                          height: Get.height * 0.23,
                        ),
                      ),
                      SizedBox(height: Get.height * 0.05),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(right: Get.width * 0.02),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "Order Number",
                                    style: TextStyle(
                                      fontSize: Get.height * 0.023,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(
                                    height: Get.height * 0.01,
                                  ),
                                  Text(
                                    "Order Date",
                                    style: TextStyle(
                                        fontSize: Get.height * 0.023,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(
                                    height: Get.height * 0.01,
                                  ),
                                  Text(
                                    "Total Payed",
                                    style: TextStyle(
                                        fontSize: Get.height * 0.023,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: EdgeInsets.only(left: Get.width * 0.02),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "87718209",
                                    style: TextStyle(
                                      fontSize: Get.height * 0.023,
                                    ),
                                  ),
                                  SizedBox(
                                    height: Get.height * 0.01,
                                  ),
                                  Text(
                                    "Jun 07 2022, 14:05",
                                    style: TextStyle(
                                      fontSize: Get.height * 0.023,
                                    ),
                                  ),
                                  SizedBox(
                                    height: Get.height * 0.01,
                                  ),
                                  Text(
                                    "Free",
                                    style: TextStyle(
                                      fontSize: Get.height * 0.023,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: Get.height * 0.06),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "Your payment is currently pending, you will be \nnotified when it has gone through so you can view your analytics. Feel free to close the app for now.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              height: 1.4, fontSize: Get.height * 0.018),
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
