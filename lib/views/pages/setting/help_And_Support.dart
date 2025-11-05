import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/responsive.dart';

import '../../../utils/app_colors.dart';
import 'customWidgets.dart';

class HelpAndSupportScreen extends StatefulWidget {
  @override
  _HelpAndSupportScreenState createState() => _HelpAndSupportScreenState();
}

class _HelpAndSupportScreenState extends State<HelpAndSupportScreen> {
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
          "Help & Support",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: Get.width,
        height: Get.height,
        padding: EdgeInsets.symmetric(
            horizontal: Responsive.isTablet(context) ? Get.width * 0.1 : 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: Get.height * 0.03,
              ),
              Text(
                "Help, I have a question & I need an answer",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: Get.height * 0.03,
              ),
              Text(
                "From your career list topics, we can suggest you best videos, courses, feeds for you",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(
                height: Get.height * 0.03,
              ),
              Text(
                "FAQ",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: Get.height * 0.01,
              ),
              Theme(
                data: Theme.of(context)
                    .copyWith(dividerColor: Colors.transparent),
                child: Container(
                  width: double.infinity,
                  // height: 100,
                  // padding: EdgeInsets.symmetric(horizontal: 5, vertical: 07),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 1.5, color: Colors.grey.shade300),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: expendedTile(title: 'Can I change my plan?'),
                  ),
                ),
              ),
              SizedBox(
                height: Get.height * 0.02,
              ),
              Theme(
                data: Theme.of(context)
                    .copyWith(dividerColor: Colors.transparent),
                child: Container(
                  width: double.infinity,
                  // height: 100,
                  // padding: EdgeInsets.symmetric(horizontal: 5, vertical: 07),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 1.5, color: Colors.grey.shade300),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: expendedTile(title: 'How do I verify my account?'),
                  ),
                ),
              ),
              SizedBox(
                height: Get.height * 0.02,
              ),
              Theme(
                data: Theme.of(context)
                    .copyWith(dividerColor: Colors.transparent),
                child: Container(
                  width: double.infinity,
                  // height: 100,
                  // padding: EdgeInsets.symmetric(horizontal: 5, vertical: 07),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 1.5, color: Colors.grey.shade300),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: expendedTile(title: 'Can I change my plan later?'),
                  ),
                ),
              ),
              SizedBox(
                height: Get.height * 0.02,
              ),
              Theme(
                data: Theme.of(context)
                    .copyWith(dividerColor: Colors.transparent),
                child: Container(
                  width: double.infinity,
                  // height: 100,
                  // padding: EdgeInsets.symmetric(horizontal: 5, vertical: 07),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 1.5, color: Colors.grey.shade300),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: expendedTile(
                        title: 'How do I change my account email?'),
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(right: 10, bottom: 20),
        child: FloatingActionButton(
          backgroundColor: buttonColor,
          onPressed: () {
            showDialog(
                context: context,
                builder: (BuildContext context) {
                  return Dialog(
                    shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(20.0)), //this right here
                    child: Container(
                      height: Get.height * 0.64,
                      width: Get.width,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                        ),
                        child: ListView(
                          //   mainAxisAlignment: MainAxisAlignment.start,
                          // crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Contact Us",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                                Spacer(),
                                InkWell(
                                  onTap: () {
                                    Get.back();
                                  },
                                  child: Container(
                                    height: Get.height * 0.09,
                                    decoration: BoxDecoration(
                                        color: Colors.grey.withOpacity(0.5),
                                        shape: BoxShape.circle),
                                    child: Center(
                                        child: Icon(
                                      Icons.close,
                                      size: 20,
                                    )),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: Get.height * 0.02,
                            ),
                            Text(
                              "Name",
                              style: TextStyle(fontSize: 12),
                            ),
                            SizedBox(
                              height: Get.height * 0.02,
                            ),
                            customTextField(
                              text: "Your Name",
                            ),
                            SizedBox(
                              height: Get.height * 0.02,
                            ),
                            Text(
                              "Email Address",
                              style: TextStyle(fontSize: 12),
                            ),
                            SizedBox(
                              height: Get.height * 0.02,
                            ),
                            customTextField(text: "Your Email Address"),
                            SizedBox(
                              height: Get.height * 0.02,
                            ),
                            Text(
                              "What you want to know?",
                              style: TextStyle(fontSize: 12),
                            ),
                            SizedBox(
                              height: Get.height * 0.01,
                            ),
                            customTextField(text: "Your issue here"),
                            SizedBox(
                              height: Get.height * 0.03,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.back();
                              },
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: resizableButton(
                                    HPadding: Get.width * 0.3,
                                    VPadding: 20,
                                    border: 14,
                                    name: "Send"),
                              ),
                            ),
                            SizedBox(
                              height: Get.height * 0.01,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                });
          },
          child: Icon(
            Icons.mail_outline_rounded,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  expendedTile({String? title}) {
    return ExpansionTile(
      iconColor: Color(0xff1C232E),
      maintainState: true,
      collapsedBackgroundColor: Colors.white,
      backgroundColor: Color(0xffF4F4F5),
      title: Text(
        title!,
        style: TextStyle(
          color: Colors.black,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          child: Text(
            "Click on the Settings icon on your taskbar and click ‘Careers List’. Click edit - in the top right corner to remove careers and click the plus icon - in the bottom right to add careers.",
            textAlign: TextAlign.start,
          ),
        ),
      ],
    );
  }
}
