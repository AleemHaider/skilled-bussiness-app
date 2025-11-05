import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/pages/subscription/freeTrial/credit_debit_screen.dart';

import '../../../utils/app_colors.dart';
import '../../responsive.dart';

class ChoosePaymentMethod extends StatefulWidget {
  @override
  _ChoosePaymentMethodState createState() => _ChoosePaymentMethodState();
}

class _ChoosePaymentMethodState extends State<ChoosePaymentMethod> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: () {
              Get.back();
            },
            child: Container(
              padding: EdgeInsets.all(15),
              decoration:
                  BoxDecoration(shape: BoxShape.circle, color: backButtonColor),
              child: Center(
                child: Icon(
                  Icons.arrow_back_ios,
                  color: Colors.black,
                  size: 15,
                ),
              ),
            ),
          ),
        ),
        title: Text(
          "Add New Payment Method",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: Responsive.isTablet(context)
            ? EdgeInsets.only(
                right: Get.width * 0.1,
                left: Get.width * 0.15,
              )
            : EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (Responsive.isTablet(context))
              SizedBox(height: Get.height * 0.05),
            SizedBox(
              height: Get.height * 0.03,
            ),
            Text(
              "Choose Method",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(
              height: Get.height * 0.03,
            ),
            InkWell(
                onTap: () {
                  Get.to(CreditDebitScreen(
                    fromSettings: true,
                  ));
                },
                child: buildTile("assets/sidebar.png", "Credit or Debit Card")),
            SizedBox(
              height: Get.height * 0.012,
            ),
            buildTile("assets/paypal.png", "PayPal"),
            SizedBox(
              height: Get.height * 0.012,
            ),
            buildTile("assets/apple-pay.png", "Apple Pay"),
            SizedBox(
              height: Get.height * 0.012,
            ),
            buildTile("assets/pay-icon.png", "Google Pay"),
          ],
        ),
      ),
    );
  }
}

Widget buildTile(String image, String title) {
  return ListTile(
    contentPadding: EdgeInsets.symmetric(vertical: 7, horizontal: 10),
    shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.grey.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(12)),
    leading: Container(
      decoration: BoxDecoration(shape: BoxShape.circle, color: backButtonColor),
      padding: EdgeInsets.only(left: 11, top: 10, bottom: 10, right: 10),
      child: Container(
        child: Image.asset(
          image,
          fit: BoxFit.contain,
          height: 30,
          width: 30,
        ),
      ),
    ),
    title: Text(
      title,
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
    ),
    trailing: Icon(
      Icons.arrow_forward_ios,
      size: 15,
    ),
  );
}
