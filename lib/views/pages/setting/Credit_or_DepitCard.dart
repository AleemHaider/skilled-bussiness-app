import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/app_colors.dart';
import '../../responsive.dart';
import 'customWidgets.dart';

class AddCreditCardOrDebitCard extends StatefulWidget {
  @override
  _AddCreditCardOrDepitCardState createState() =>
      _AddCreditCardOrDepitCardState();
}

class _AddCreditCardOrDepitCardState extends State<AddCreditCardOrDebitCard> {
  DateTime? dateTime;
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
          "Credit or Debit Card",
          style: TextStyle(
            color: Colors.black,
          ),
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (Responsive.isTablet(context))
                SizedBox(
                  height: Get.height * 0.05,
                ),
              SizedBox(
                height: Get.height * 0.02,
              ),
              Text(
                "Card number",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: Get.height * 0.01,
              ),
              TextFormField(
                // obscureText: obsecureTxt,
                decoration: InputDecoration(
                    filled: true,
                    fillColor: backButtonColor,
                    border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: blueColor),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6)),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        12,
                      ),
                      borderSide: BorderSide(
                        color: Color(0xffE94235),
                      ),
                    ),
                    hintText: "1234384855",
                    hintStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff8D9196),
                    ),
                    //suffixIcon: icon,
                    suffix: Container(
                      padding: EdgeInsets.all(2),
                      child: Image.asset(
                        "assets/croper.png",
                        height: Get.height * 0.03,
                      ),
                      decoration: BoxDecoration(
                          color: Colors.white, shape: BoxShape.circle),
                    )),
              ),
              SizedBox(
                height: Get.height * 0.02,
              ),
              Text(
                "Cardholder",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: Get.height * 0.01,
              ),
              customTextField(text: "John Deo"),
              SizedBox(
                height: Get.height * 0.02,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Expires"),
                      SizedBox(
                        height: Get.height * 0.01,
                      ),
                      Container(
                        height: Get.height * 0.09,
                        width: Responsive.isTablet(context)
                            ? Get.width * 0.35
                            : Get.width * 0.4,
                        padding: EdgeInsets.symmetric(
                            horizontal: Get.width * 0.03, vertical: 18),
                        decoration: BoxDecoration(
                            color: backButtonColor,
                            borderRadius: BorderRadius.circular(16)),
                        child: Row(
                          children: [
                            dateTime != null
                                ? Text(
                                    "${dateTime!.year.toString()}/${dateTime!.day.toString()}/${dateTime!.month.toString()}",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: hintTextColor),
                                  )
                                : Text(
                                    "DD/MM/YY",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: hintTextColor),
                                  ),
                            Spacer(),
                            InkWell(
                                onTap: () async {
                                  dateTime = await showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime(1999),
                                          lastDate: DateTime.now())
                                      .then((value) {
                                    setState(() {});
                                  });
                                },
                                child: Image.asset(
                                  "assets/calendar.png",
                                  // height: Get.height * 0.05,
                                  // width: Get.width * 0.06,
                                  cacheHeight: 25,
                                  fit: BoxFit.fill,
                                ))
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: Get.width * 0.02,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("CVC"),
                      SizedBox(
                        height: Get.height * 0.01,
                      ),
                      Container(
                        height: Get.height * 0.09,
                        width: Responsive.isTablet(context)
                            ? Get.width * 0.35
                            : Get.width * 0.4,
                        padding: EdgeInsets.only(
                          left: 16,
                        ),
                        decoration: BoxDecoration(
                            color: backButtonColor,
                            borderRadius: BorderRadius.circular(16)),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Required",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: hintTextColor),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(
                height: Get.height * 0.04,
              ),
              InkWell(
                  onTap: () {
                    print("my Date and time $dateTime");
                  },
                  child: customButton("Save", buttonColor))
            ],
          ),
        ),
      ),
    );
  }

  // Widget customTextField(String text, String image) {
  //   return Container(
  //     decoration: BoxDecoration(
  //         color: backgroundColor, borderRadius: BorderRadius.circular(16)),
  //     child: TextField(
  //       decoration: InputDecoration(
  //         border: const OutlineInputBorder(
  //           borderSide: BorderSide.none,
  //           borderRadius: BorderRadius.all(
  //             Radius.circular(16),
  //           ),
  //         ),
  //         filled: true,
  //         fillColor: Colors.grey.withOpacity(0.3),
  //         hintText: text,
  //         hintStyle: TextStyle(
  //           fontSize: 16,
  //           fontWeight: FontWeight.w500,
  //           color: Color(0xff8D9196),
  //         ),
  //         suffix: Container(
  //           height: Get.height * 0.04,
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             shape: BoxShape.circle,
  //           ),
  //           child: Image.asset(
  //             image,
  //             // height: Get.height * 0.03,
  //           ),
  //         ),
  //       ),
  //
  //       // obscureText: obsecureTxt,
  //       // decoration: InputDecoration(
  //       //   filled: true,
  //       //   fillColor: Colors.grey.withOpacity(0.3),
  //       //   border: const OutlineInputBorder(
  //       //     borderSide: BorderSide.none,
  //       //     borderRadius: BorderRadius.all(
  //       //       Radius.circular(16),
  //       //     ),
  //       //   ),
  //       //   focusedBorder: OutlineInputBorder(
  //       //     borderSide: BorderSide(color: blueColor),
  //       //     borderRadius: BorderRadius.circular(10),
  //       //   ),
  //       //   disabledBorder:
  //       //       OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
  //       //   errorBorder: OutlineInputBorder(
  //       //     borderRadius: BorderRadius.circular(
  //       //       12,
  //       //     ),
  //       //     borderSide: BorderSide(
  //       //       color: Color(0xffE94235),
  //       //     ),
  //       //   ),
  //       //   hintText: text,
  //       //   hintStyle: TextStyle(
  //       //     fontSize: 16,
  //       //     fontWeight: FontWeight.w500,
  //       //     color: Color(0xff8D9196),
  //       //   ),
  //       //   suffix: Container(
  //       //     height: Get.height * 0.04,
  //       //     decoration: BoxDecoration(
  //       //       color: Colors.white,
  //       //       shape: BoxShape.circle,
  //       //     ),
  //       //     child: Image.asset(
  //       //       image,
  //       //       // height: Get.height * 0.03,
  //       //     ),
  //       //   ),
  //       // ),
  //     ),
  //   );
  // }
}
