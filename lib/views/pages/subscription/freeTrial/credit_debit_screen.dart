import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/controllers/navigation_controller.dart';
import 'package:skilled_business/views/pages/bottom_navigation/bottom_navigation.dart';
import 'package:skilled_business/views/responsive.dart';
import 'package:skilled_business/views/widgets/custom_button.dart';

import '../../../../utils/app_colors.dart';

class CreditDebitScreen extends StatefulWidget {
  const CreditDebitScreen({Key? key, this.fromSettings = false})
      : super(key: key);

  final bool fromSettings;

  @override
  _CreditDebitScreenState createState() => _CreditDebitScreenState();
}

class _CreditDebitScreenState extends State<CreditDebitScreen> {
  DateTime selectedDate = DateTime(2016, 1, 15);
  TextEditingController dob = TextEditingController();

  @override
  void initState() {
    super.initState();
    dob.text = 'DD/YY/MM';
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
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.black,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                ),
          title: const Text(
            "Credit or Debit Card",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
                right: Responsive.isTablet(context) ? Get.width * 0.3 : 0,
                left: Responsive.isTablet(context) ? Get.width * 0.175 : 0),
            child: Container(
              height: Get.height,
              color: BGcolor,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Card number',
                      style: TextStyle(fontSize: 12),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Container(
                      height: 56,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: bgcolor),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: TextFormField(
                          style: const TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            contentPadding:
                                const EdgeInsets.only(bottom: 10, left: 10),
                            errorBorder: InputBorder.none,
                            errorStyle: const TextStyle(fontSize: 0, height: 0),
                            focusedErrorBorder: InputBorder.none,
                            fillColor: bgcolor,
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
                            hintText: ('1234 5678 1234 '),
                            // prefixIcon: Icon(Icons.search,),

                            suffixIcon: const Padding(
                              padding: EdgeInsets.only(bottom: 15, right: 30),
                              child: const Image(
                                  image: AssetImage('assets/scanner.png'),
                                  height: 32),
                            ),

                            hintStyle: const TextStyle(
                                color: Colors.grey,
                                fontSize: 16,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    const Text(
                      'Cardholder',
                      style: TextStyle(fontSize: 12),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    SizedBox(
                        height: 56,
                        width: double.infinity,
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: payemntbg,
                            hintText: 'Laila mathew',
                            hintStyle: const TextStyle(color: Colors.grey),
                            contentPadding:
                                const EdgeInsets.only(bottom: 35, left: 20),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none),
                          ),
                        )),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Expires',
                              style: TextStyle(fontSize: 12),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            SizedBox(
                              width: Responsive.isTablet(context)
                                  ? Get.width * 0.19
                                  : 155,
                              height: 56,
                              child: TextField(
                                onTap: () {
                                  _getDateFromUser(context);
                                },
                                readOnly: true,
                                keyboardType: TextInputType.datetime,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: payemntbg,
                                  hintText: dob.text,
                                  hintStyle:
                                      const TextStyle(color: Colors.black),
                                  contentPadding: const EdgeInsets.only(
                                      bottom: 35, left: 20),
                                  suffixIcon: const Padding(
                                      padding:
                                          EdgeInsets.only(bottom: 2, right: 0),
                                      child: Icon(
                                        Icons.calendar_today,
                                        color: Colors.grey,
                                        size: 20,
                                      )),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide.none),
                                ),
                              ),
                            )
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'CVC',
                              style: TextStyle(fontSize: 12),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            SizedBox(
                              width: Responsive.isTablet(context)
                                  ? Get.width * 0.19
                                  : 155,
                              height: 56,
                              child: TextField(
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: payemntbg,
                                  hintText: 'Required',
                                  hintStyle:
                                      const TextStyle(color: Colors.grey),
                                  contentPadding: const EdgeInsets.only(
                                      bottom: 35, left: 20),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide.none),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    SizedBox(
                      height: Get.height * 0.07,
                    ),

                    CustomButton(
                      text: "SAVE",
                      funct: () {
                        if (widget.fromSettings) {
                          Get.to(() => BottomNavigation(
                                index: 4,
                              ));
                        }

                        final NavController _controller = Get.find();

                        _controller.updateSubscriptionIndex(7);
                      },
                    ),
                    // Container(
                    //   width: double.infinity,
                    //   height: 62,
                    //   child: MaterialButton(
                    //       onPressed: () {
                    //         Get.to(
                    //           () => PaymentMethod(),
                    //         );
                    //       },
                    //       // minWidth: 330,
                    //       // height: 62,
                    //       color: buttoncolor,
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(12),
                    //       ),
                    //       child: Text(
                    //         'SELECT PLAN',
                    //         style: TextStyle(
                    //             fontSize: 16,
                    //             fontWeight: FontWeight.w700,
                    //             color: Colors.black),
                    //       )),
                    // ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _getDateFromUser(ctx) {
    showCupertinoModalPopup(
        context: ctx,
        builder: (_) => Container(
              height: 190,
              color: Colors.white,
              child: Column(
                children: [
                  SizedBox(
                    height: 180,
                    child: CupertinoDatePicker(
                        mode: CupertinoDatePickerMode.date,
                        initialDateTime: DateTime.now(),
                        onDateTimeChanged: (val) {
                          setState(() {
                            selectedDate = val;
                            dob.text =
                                '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}';
                          });
                        }),
                  ),
                ],
              ),
            ));
  }
}
