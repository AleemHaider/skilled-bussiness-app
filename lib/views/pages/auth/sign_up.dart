import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/utils/app_Colors.dart';
import 'package:skilled_business/views/widgets/password_field.dart';

import '../../../views/widgets/custom_button.dart';
import '../../../views/widgets/custom_text_field.dart';
import '../../responsive.dart';
import '../bottom_navigation/bottom_navigation.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({Key? key}) : super(key: key);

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
          "",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            color: backgroundColor,
            padding: EdgeInsets.symmetric(
                horizontal:
                    Responsive.isTablet(context) ? Get.width * 0.3 : 16),
            child: Column(
              crossAxisAlignment: Responsive.isTablet(context)
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: [
                const Text(
                  'Create new account',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 5.0),
                const Text(
                  'Create a new account to join with us',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.03,
                ),
                Row(
                  children: const [
                    Text(
                      'Company Name',
                    ),
                    Text(
                      '*',
                      style: TextStyle(
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                customTextField(text: "Name"),
                const SizedBox(
                  height: 16,
                ),
                Row(
                  children: const [
                    Text(
                      'Email',
                    ),
                    Text(
                      '*',
                      style: TextStyle(
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                customTextField(text: "Enter your email"),
                const SizedBox(
                  height: 16,
                ),
                Row(
                  children: const [
                    Text(
                      'Password',
                    ),
                    Text(
                      '*',
                      style: TextStyle(
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                PasswordField(),
                Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 4),
                      padding: const EdgeInsets.only(bottom: 10),
                      child: const Text(
                        '.',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Text(
                      'Password 8-16 character',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                  ],
                ),
                Row(
                  children: const [
                    Text(
                      'Confirm Password',
                    ),
                    Text(
                      '*',
                      style: TextStyle(
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                PasswordField(
                  hintText: "Confirm Password",
                ),
                const SizedBox(
                  height: 30,
                ),
                CustomButton(
                  text: 'SIGN UP',
                  funct: () {
                    Get.offAll(
                      () => BottomNavigation(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
