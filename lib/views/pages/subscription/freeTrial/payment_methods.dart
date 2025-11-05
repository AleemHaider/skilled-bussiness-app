import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skilled_business/controllers/navigation_controller.dart';
import 'package:skilled_business/views/responsive.dart';
import 'package:skilled_business/views/widgets/custom_button.dart';

import '../../../../utils/app_colors.dart';
import '../../creat_post/widget.dart';

class PaymentMethod extends StatefulWidget {
  PaymentMethod({
    this.isShow,
  });
  bool? isShow;
  @override
  _PaymentMethodState createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  int selectedCon = -1;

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
            "Payment Method",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: SafeArea(
            child: Container(
              margin: EdgeInsets.only(
                  top: 10,
                  left: 20,
                  right: Responsive.isTablet(context) ? Get.width * 0.1 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Payment Methods",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(height: screenheight * 0.02),
                  SizedBox(
                    height: Responsive.isTablet(context)
                        ? Get.height * 0.045
                        : screenheight * 0.02,
                  ),
                  widget.isShow!
                      ? Column(
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  selectedCon = 0;

                                  print(selectedCon);
                                });
                              },
                              onLongPress: () {
                                setState(() {
                                  selectedCon = -1;
                                });
                              },
                              child: Stack(
                                children: [
                                  Container(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    // height: screenheight * 0.08,
                                    width: screenwidth,
                                    margin: const EdgeInsets.only(top: 12),
                                    decoration: selectedCon == 0
                                        ? BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                                color: checkboxcolor))
                                        : BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(color: bgcolor)),
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: screenwidth * 0.06,
                                        ),
                                        Container(
                                            height: 45,
                                            width: 45,
                                            // margin: EdgeInsets.only(top: 12),
                                            decoration: const BoxDecoration(
                                                color: bgcolor,
                                                shape: BoxShape.circle),
                                            child: Image.asset(
                                              "assets/apple.png",
                                              fit: BoxFit.fitWidth,
                                            )),
                                        SizedBox(
                                          width: screenwidth * 0.06,
                                        ),
                                        myText(
                                          text: "**  **  **",
                                          style: GoogleFonts.manrope(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 6.0),
                                          child: myText(
                                            text: "  5674",
                                            style: GoogleFonts.manrope(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  selectedCon == 0
                                      ? const Positioned(
                                          right: 0,
                                          top: 13,
                                          child: const Image(
                                            image: const AssetImage(
                                                'assets/conwithcheck.png'),
                                            height: 40,
                                          ))
                                      : Container(height: 0, width: 0),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  selectedCon = 1;

                                  print(selectedCon);
                                });
                              },
                              onLongPress: () {
                                setState(() {
                                  selectedCon = -1;
                                });
                              },
                              child: Stack(
                                children: [
                                  Container(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    // height: screenheight * 0.08,
                                    width: screenwidth,
                                    margin: const EdgeInsets.only(top: 12),
                                    decoration: selectedCon == 1
                                        ? BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                                color: checkboxcolor))
                                        : BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(color: bgcolor)),
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: screenwidth * 0.06,
                                        ),
                                        Container(
                                            height: 45,
                                            width: 45,
                                            // margin: EdgeInsets.only(top: 12),
                                            decoration: const BoxDecoration(
                                                color: bgcolor,
                                                shape: BoxShape.circle),
                                            child: Image.asset(
                                              "assets/paypal_circle.png",
                                              fit: BoxFit.fitWidth,
                                            )),
                                        SizedBox(
                                          width: screenwidth * 0.06,
                                        ),
                                        myText(
                                          text: "**  **  **",
                                          style: GoogleFonts.manrope(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 6.0),
                                          child: myText(
                                            text: "  5676",
                                            style: GoogleFonts.manrope(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  selectedCon == 1
                                      ? const Positioned(
                                          right: 0,
                                          top: 13,
                                          child: Image(
                                            image: AssetImage(
                                                'assets/conwithcheck.png'),
                                            height: 40,
                                          ))
                                      : Container(height: 0, width: 0),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  selectedCon = 2;

                                  print(selectedCon);
                                });
                              },
                              onLongPress: () {
                                setState(() {
                                  selectedCon = -1;
                                });
                              },
                              child: Stack(
                                children: [
                                  Container(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    // height: screenheight * 0.08,
                                    width: screenwidth,
                                    margin: const EdgeInsets.only(top: 12),
                                    decoration: selectedCon == 2
                                        ? BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                                color: checkboxcolor))
                                        : BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(color: bgcolor)),
                                    child: Row(
                                      children: [
                                        SizedBox(
                                          width: screenwidth * 0.06,
                                        ),
                                        Container(
                                            height: 45,
                                            width: 45,
                                            // margin: EdgeInsets.only(top: 12),
                                            decoration: const BoxDecoration(
                                                color: bgcolor,
                                                shape: BoxShape.circle),
                                            child: Image.asset(
                                              "assets/img_8.png",
                                              fit: BoxFit.fitWidth,
                                            )),
                                        SizedBox(
                                          width: screenwidth * 0.06,
                                        ),
                                        myText(
                                          text: "**  **  **",
                                          style: GoogleFonts.manrope(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 6.0),
                                          child: myText(
                                            text: "  5676",
                                            style: GoogleFonts.manrope(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  selectedCon == 2
                                      ? const Positioned(
                                          right: 0,
                                          top: 13,
                                          child: Image(
                                            image: AssetImage(
                                                'assets/conwithcheck.png'),
                                            height: 40,
                                          ))
                                      : Container(height: 0, width: 0),
                                ],
                              ),
                            ),
                          ],
                        )
                      : const SizedBox(),

                  Container(
                    margin: const EdgeInsets.only(top: 50),
                    height: 60,
                    width: screenwidth,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: bgcolor),
                    ),
                    child: InkWell(
                      onTap: () {
                        final NavController _controller = Get.find();

                        _controller.updateSubscriptionIndex(5);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.add,
                            color: Colors.blue,
                            size: 30,
                          ),
                          const Text('  Add New Payment Method ',
                              style: const TextStyle(
                                  color: Colors.blue,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Get.height * 0.05,
                  ),
                  widget.isShow!
                      ? const SizedBox()
                      : Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: Responsive.isTablet(context)
                                  ? Get.width * 0.05
                                  : 0),
                          child: const Text(
                            'Add a payment method to start creating content. You will not be charged at all, and we will contact you after your 90 day free trial to confirm you would like to continue.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                  SizedBox(
                    height: screenheight * 0.05,
                  ),
                  widget.isShow!
                      ? CustomButton(
                          text: "NEXT",
                          funct: () {
                            final NavController _controller = Get.find();

                            _controller.updateSubscriptionIndex(8);
                          },
                        )
                      : const SizedBox(),
                  if (Responsive.isTablet(context))
                    SizedBox(
                      height: Get.height * 0.4,
                    ),
                  // CustomButton(
                  //   text: "START 90 DAY FREE TRIAL",
                  //   funct: () {
                  //     if (Responsive.isTablet(context)) {
                  //       final NavController _controller = Get.find();
                  //       _controller.updateSubscriptionIndex(5);
                  //     } else {
                  //       Get.to(() => const AddNewPaymentMethod());
                  //     }
                  //   },
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
