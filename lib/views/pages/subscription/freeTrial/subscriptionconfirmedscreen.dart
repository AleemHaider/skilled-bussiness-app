import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skilled_business/utils/app_colors.dart';
import 'package:skilled_business/views/responsive.dart';

import '../../creat_post/widget.dart';

class SubscriptionConfirmedScreen extends StatefulWidget {
  SubscriptionConfirmedScreen({Key? key, this.title}) : super(key: key);

  final String? title;

  @override
  _SubscriptionConfirmedScreenState createState() =>
      _SubscriptionConfirmedScreenState();
}

class _SubscriptionConfirmedScreenState
    extends State<SubscriptionConfirmedScreen> {
  bool isLoading = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      Timer(Duration(seconds: 3), () {
        setState(() {
          isLoading = false;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    var screenheight = MediaQuery.of(context).size.height;
    var screenwidth = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: isLoading
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  padding: EdgeInsets.only(
                      top: Responsive.isTablet(context) ? 32 : 64,
                      left: Responsive.isTablet(context) ? Get.width * 0.05 : 0,
                      right:
                          Responsive.isTablet(context) ? Get.width * 0.15 : 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: Get.height * 0.03),
                        alignment: Alignment.bottomCenter,
                        child: myText(
                          text: widget.title ?? "Subscription Confirmed ",
                          style: GoogleFonts.manrope(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: grey900),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                          left: Responsive.isTablet(context)
                              ? Get.width * 0.1
                              : Get.width * 0.25,
                          bottom: Get.height * 0.03,
                        ),
                        width: Responsive.isTablet(context)
                            ? Get.width * 0.3
                            : screenwidth * 0.65,
                        child: Image.asset(
                          "assets/Order Confirmation_Outline 2.png",
                        ),
                      ),
                      _InfoW(
                        label: "Order Number",
                        value: "87718209",
                      ),
                      _InfoW(
                        label: "Order Date",
                        value: "Jun 07 2022, 14:05",
                      ),
                      _InfoW(
                        label: "Payment Method",
                        value: "**** **** **** 5435",
                      ),
                      _InfoW(
                        label: "Total Payed",
                        value: "FREE",
                      ),
                      SizedBox(
                        height: Responsive.isTablet(context)
                            ? Get.height * 0.03
                            : screenheight * 0.04,
                      ),
                      Container(
                        alignment: Alignment.center,
                        child: myText(
                          text:
                              "Thanks for signing up for the subscription package. If you have any questions, feel free to contact us at contactskilld@gmail,com.",
                          style: GoogleFonts.manrope(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                          textAlign: TextAlign.center,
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

class _InfoW extends StatelessWidget {
  const _InfoW({
    Key? key,
    required this.label,
    required this.value,
  }) : super(key: key);

  final String label, value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: Responsive.isTablet(context) ? 80 : 40,
        ),
        SizedBox(
          width: 110,
          child: Text(
            label,
            textAlign: TextAlign.right,
            style: GoogleFonts.manrope(
                fontSize: 15, fontWeight: FontWeight.w700, color: Colors.black),
          ),
        ),
        const SizedBox(
          width: 22,
        ),
        SizedBox(
          width: 155,
          child: Text(
            value,
            textAlign: TextAlign.left,
            style: GoogleFonts.manrope(
                fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
          ),
        ),
      ],
    );
  }
}
