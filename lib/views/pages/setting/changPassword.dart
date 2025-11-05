import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/pages/auth/forgot_password.dart';

import '../../../utils/app_colors.dart';
import '../../responsive.dart';
import 'customWidgets.dart';

class ChangePassword extends StatefulWidget {
  @override
  _ChangePasswordState createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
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
        title: const Text(
          "Change Password",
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
            : const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: Get.height * 0.04,
              ),
              const Text(
                "Current password",
                style: TextStyle(fontSize: 12),
              ),
              SizedBox(
                height: Get.height * 0.02,
              ),
              customTextField(
                text: "Type password",
              ),
              SizedBox(
                height: Get.height * 0.03,
              ),
              const Text(
                "New Password",
                style: TextStyle(fontSize: 12),
              ),
              SizedBox(
                height: Get.height * 0.02,
              ),
              customTextField(text: "Type password"),
              SizedBox(
                height: Get.height * 0.03,
              ),
              const Text(
                "Retype New Password",
                style: TextStyle(fontSize: 12),
              ),
              SizedBox(
                height: Get.height * 0.01,
              ),
              customTextField(text: "Type password"),
              SizedBox(
                height: Get.height * 0.04,
              ),
              InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: customButton("Update", buttonColor)),
              SizedBox(
                height: Get.height * 0.04,
              ),
              InkWell(
                onTap: () {
                  Get.back();
                },
                child: customButton("Cancel", Colors.grey.withOpacity(0.3)),
              ),
              SizedBox(
                height: Get.height * 0.04,
              ),
              Align(
                alignment: Alignment.center,
                child: TextButton(
                    onPressed: () {
                      Get.to(() => ForgotPassword());
                    },
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(color: Colors.blue),
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
