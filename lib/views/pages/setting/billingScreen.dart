import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/app_colors.dart';
import '../../responsive.dart';
import '../bottom_navigation/bottom_navigation.dart';
import 'Choose_Payment_Method.dart';
import 'billing_history.dart';
import 'customWidgets.dart';

class BillingScreen extends StatefulWidget {
  @override
  _BillingScreenState createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  bool changeView = false;
  // //bool isCheck = false;
  // bool firstCheck = false;
  // bool secondCheck = false;
  // bool thirdCheck = false;
  bool conformButton = false;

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
          "Billing",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: Get.width,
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
              SizedBox(
                height: Get.height * 0.1,
              ),
            Row(
              children: [
                Text(
                  "Membership",
                  style: TextStyle(fontSize: 16),
                ),
                Spacer(),
                InkWell(
                  onTap: () {
                    setState(
                      () {
                        // changeView = !changeView;
                        Get.off(
                          () => BottomNavigation(
                            index: 3,
                          ),
                        );
                      },
                    );
                  },
                  child: Text(
                    // changeView ? "Cancel Membership" :

                    "Sign Up for Free",
                    style: TextStyle(
                        fontSize: 14,
                        color: blueColor,
                        decoration: TextDecoration.underline),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: Get.height * 0.03,
            ),
            Text(
              changeView
                  ? "Your next monthly charge of £395 will be applied to your selected payment method on June 9, 2022. "
                  : "You currently have no membership with Skilld",
            ),
            SizedBox(
              height: Get.height * 0.04,
            ),
            Divider(),
            SizedBox(
              height: Get.height * 0.04,
            ),
            Row(
              children: [
                Text(
                  "Payment Methods",
                  style: TextStyle(fontSize: 16),
                ),
                Spacer(),
                Text(
                  changeView ? "Add New" : "",
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: blueColor,
                      decoration: TextDecoration.underline),
                ),
              ],
            ),
            SizedBox(
              height: Get.height * 0.03,
            ),
            changeView
                ? Column(
                    children: [
                      InkWell(
                          onTap: () {
                            conformButton = false;
                            setState(() {});
                          },
                          child: buildContainer(
                            "assets/apple-pay.png",
                            "**** **** **** 2354",
                            !conformButton,
                            () {},
                          )),
                      SizedBox(
                        height: Get.height * 0.03,
                      ),
                      InkWell(
                        onTap: () {
                          conformButton = true;
                          setState(() {});
                        },
                        child: buildContainer("assets/paypal.png",
                            "**** **** **** 5435", conformButton, () {}),
                      ),
                      SizedBox(
                        height: Get.height * 0.03,
                      ),
                      buildContainer("assets/uim_master-card.png",
                          "**** **** **** 5435", false, () {}),
                    ],
                  )
                : InkWell(
                    onTap: () {
                      Get.to(
                        () => ChoosePaymentMethod(),
                      );
                    },
                    child: Container(
                      width: Get.width,
                      padding: EdgeInsets.only(top: 22, bottom: 20),
                      decoration: BoxDecoration(
                          border: Border.all(width: 0.3, color: Colors.grey),
                          borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add,
                            color: blueColor,
                          ),
                          SizedBox(
                            width: Get.width * 0.01,
                          ),
                          Text(
                            "Add Payment Method",
                            style: TextStyle(fontSize: 14, color: blueColor),
                          ),
                        ],
                      ),
                    ),
                  ),
            Spacer(),
            conformButton
                ? customButton("CONFIRM CHANGE", buttonColor)
                : InkWell(
                    onTap: () {
                      Get.to(Billing_History());
                    },
                    child: ListTile(
                      //  contentPadding: EdgeInsets.symmetric(vertical: 10,v),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Colors.grey.withOpacity(0.3)),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      title: Text(
                        "Billing History",
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        "View Your Billing History",
                        style: TextStyle(
                          fontSize: 12,
                        ),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 15,
                      ),
                    ),
                  ),
            if (Responsive.isTablet(context))
              SizedBox(
                height: Get.height * 0.1,
              )
          ],
        ),
      ),
    );
  }

  Widget buildContainer(
      String image, String title, bool isCheck, Function function) {
    return Container(
      // padding: EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      decoration: BoxDecoration(
          border: Border.all(
            width: 0.2,
            color: Colors.grey.withOpacity(0.5),
          ),
          borderRadius: BorderRadius.circular(12)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              // height: Get.height * 0.04,
              //width: Get.width * 0.07,

              decoration:
                  BoxDecoration(shape: BoxShape.circle, color: backButtonColor),
              padding: EdgeInsets.all(10),
              child: Container(
                child: Image.asset(
                  image,
                  fit: BoxFit.fill,
                  height: Get.height * 0.037,
                  width: Get.height * 0.037,
                ),
              ),
            ),
          ),
          SizedBox(
            width: Get.width * 0.03,
          ),
          Padding(
            padding: EdgeInsets.only(top: Get.height * 0.028),
            child: Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          Spacer(),
          isCheck
              ? Align(
                  alignment: Alignment.topRight,
                  child: Image.asset(
                    "assets/Rectangle 17957.png",
                    fit: BoxFit.cover,
                    height: Get.height * 0.05,
                  ))
              : Container(),
        ],
      ),
    );
  }
}
