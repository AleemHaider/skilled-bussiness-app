import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skilled_business/views/responsive.dart';
import 'package:skilled_business/views/widgets/custom_button.dart';

import '../../../../controllers/navigation_controller.dart';
import '../../../../utils/app_colors.dart';
import '../../creat_post/widget.dart';

class Checkoutdepit extends StatefulWidget {
  @override
  _CheckoutdepitState createState() => _CheckoutdepitState();
}

class _CheckoutdepitState extends State<Checkoutdepit> {
  @override
  Widget build(BuildContext context) {
    var screenheight = MediaQuery.of(context).size.height;
    var screenwidth = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async {
        final NavController controller = Get.find();
        controller.updateSubscriptionIndex(controller.subscriptionIndex - 1);

        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: (Responsive.isTablet(context))
              ? null
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () {
                      final NavController controller = Get.find();
                      controller.updateSubscriptionIndex(
                          controller.subscriptionIndex - 1);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: backButtonColor),
                      child: const Center(
                        child: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.black,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                ),
          title: const Text(
            "Checkout",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Container(
              padding: EdgeInsets.only(
                  left: Responsive.isTablet(context) ? screenwidth * 0.025 : 0,
                  right: Responsive.isTablet(context) ? Get.width * 0.12 : 0),
              margin: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  myText(
                    text: "Selected Payment",
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: screenheight * 0.02,
                  ),
                  Container(
                    height: screenheight * 0.08,
                    width: screenwidth,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: greycolor)),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 12,
                        ),
                        Image.asset(
                          "assets/img_8.png",
                          width: 42,
                        ),
                        SizedBox(
                          width: 22,
                        ),
                        myText(
                          text: "****  ****  ****",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6.0),
                          child: myText(
                            text: "  567",
                            style: GoogleFonts.manrope(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: screenheight * 0.02,
                  ),
                  myText(
                    text: "Discount Code",
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: screenheight * 0.02,
                  ),
                  Container(
                    height: screenheight * 0.08,
                    width: screenwidth,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: greycolor),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        style: const TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          errorBorder: InputBorder.none,
                          errorStyle: TextStyle(fontSize: 0, height: 0),
                          focusedErrorBorder: InputBorder.none,
                          fillColor: greycolor,
                          filled: true,
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(12)),
                          focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(12)),
                          border: UnderlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(12)),
                          hintText: ('Enter Code Here'),
                          // prefixIcon: Icon(Icons.search,color: dividercolor,),

                          hintStyle: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: screenheight * 0.03,
                  ),
                  Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        border: Border.all(
                            width: 1.0, color: greyColor.withOpacity(0.7)),
                        borderRadius: BorderRadius.circular(8.0)),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: myText(
                          text:
                              "You will be charged the following amount when your current subscription plan runs out. Your current plan will automatically be cancelled, and replaced with the new plan.",
                          style: GoogleFonts.manrope(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: arrow),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: screenheight * 0.05,
                  ),

                  InkWell(
                    onTap: () {
                      final NavController _controller = Get.find();
                      _controller.updateSubscriptionIndex(10);
                    },
                    child: Container(
                        //margin: EdgeInsets.symmetric(horizontal: 22),
                        height: screenheight * 0.08,
                        width: screenwidth,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white,
                          border: Border.all(color: greycolor),
                        ),
                        child: Row(
                          //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: screenwidth * 0.04,
                            ),
                            myText(
                              text: "Total",
                              style: GoogleFonts.manrope(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: arrow),
                            ),
                            SizedBox(
                                width: Responsive.isTablet(context)
                                    ? Get.width * 0.55
                                    : screenwidth * 0.6),
                            myText(
                              text: "FREE",
                              style: GoogleFonts.manrope(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black),
                            ),
                          ],
                        )),
                  ),
                  SizedBox(
                    height: screenheight * 0.05,
                  ),

                  CustomButton(
                    text: "PAY",
                    funct: () {
                      final NavController _controller = Get.find();

                      _controller.updateSubscriptionIndex(9);
                    },
                  ),
                  // Container(
                  //   width: screenwidth,
                  //   height: screenheight * 0.09,
                  //   decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.circular(12),
                  //       color: primaryColor),
                  //   child: elevatedButton(
                  //       text: "PAY",
                  //       onpress: () {
                  //         Navigator.pushReplacement(
                  //             context,
                  //             MaterialPageRoute(
                  //                 builder: (ctx) =>
                  //                     SubscriptionConfirmedScreen()));
                  //       }),
                  // )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
