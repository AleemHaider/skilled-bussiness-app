import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/pages/auth/verify_code.dart';
import 'package:skilled_business/views/widgets/custom_text_field.dart';

import '../../../utils/app_colors.dart';
import '../../../views/widgets/custom_button.dart';
import '../../responsive.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({Key? key, this.showAppbarTitle = true})
      : super(key: key);
  final bool showAppbarTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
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
        title: showAppbarTitle
            ? const Text(
                "Forgot Password",
                style: TextStyle(color: Colors.black),
              )
            : null,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: Responsive.isTablet(context) ? Get.width * 0.3 : 16),
          width: double.infinity,
          color: backgroundColor,
          child: Column(
            crossAxisAlignment: Responsive.isTablet(context)
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.01,
              ),
              if (Responsive.isTablet(context))
                SizedBox(
                  height: 150,
                  width: 150,
                  child: Image.asset("assets/forgot.png"),
                ),
              const Text(
                'Forgot Password?',
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: textColor),
              ),
              const SizedBox(
                height: 8,
              ),
              Text(
                'Please enter the email address associate with your account',
                textAlign: Responsive.isTablet(context)
                    ? TextAlign.center
                    : TextAlign.start,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.05,
              ),
              Row(
                children: const [
                  Text(
                    'Email',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '*',
                    style: TextStyle(
                      color: Colors.deepOrange,
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 8,
              ),
              customTextField(text: "Enter your email"),
              const SizedBox(
                height: 32,
              ),
              CustomButton(
                text: 'SEND CODE',
                funct: () {
                  Get.to(() => const VerifyCode());
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
