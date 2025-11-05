import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/pages/auth/forgot_password.dart';
import 'package:skilled_business/views/pages/auth/sign_up.dart';
import 'package:skilled_business/views/pages/setting/customWidgets.dart';
import 'package:skilled_business/views/widgets/custom_button.dart';
import 'package:skilled_business/views/widgets/password_field.dart';

import '../../../utils/app_colors.dart';
import '../../responsive.dart';
import '../bottom_navigation/bottom_navigation.dart';

class SignIn extends StatefulWidget {
  const SignIn({Key? key}) : super(key: key);

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  bool value = false;

  bool isVisible = false;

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
        title: const Text(
          "",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
              horizontal: Responsive.isTablet(context) ? Get.width * 0.3 : 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: Responsive.isTablet(context)
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: [
                if (Responsive.isTablet(context))
                  SizedBox(
                    height: 150,
                    width: 150,
                    child: Image.asset("assets/skilldlogo.jpg"),
                  ),
                const Text(
                  'Welcome Back !',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Text(
                  'Please login to your account',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: lightgreyColor,
                  ),
                ),
                SizedBox(
                  height: Get.height * 0.04,
                ),
                Row(
                  children: const [
                    Text(
                      'Email',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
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
                customTextField(
                  text: "Enter your Email",
                ),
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
                const SizedBox(
                  height: 16,
                ),
                Row(
                  children: [
                    Checkbox(
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(width: 0.2),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        value: value,
                        onChanged: (bool? value) {
                          setState(() {
                            this.value = value!;
                          });
                        }),
                    const Text(
                      'Remember me',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: () {
                        Get.to(() => const ForgotPassword(
                              showAppbarTitle: false,
                            ));
                      },
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: blueColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 16,
                ),
                CustomButton(
                    text: 'LOG IN',
                    funct: () {
                      Get.offAll(() => BottomNavigation());
                    }),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Dont\' have account?',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(() => const SignUpView());
                      },
                      child: const Text(
                        'Sign up',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: blueColor,
                        ),
                      ),
                    )
                  ],
                ),
                // const SizedBox(
                //   height: 32,
                // ),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     TextButton(onPressed: (){
                //       Get.to(()=> BottomNavigaionBaar() );
                //     }, child: const Text(
                //       'Continue as guest',
                //       textAlign: TextAlign.center,
                //       style: TextStyle(
                //           fontSize: 16,
                //           fontWeight: FontWeight.w500,
                //           color: Colors.black
                //       ),
                //     ))
                //   ],
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
