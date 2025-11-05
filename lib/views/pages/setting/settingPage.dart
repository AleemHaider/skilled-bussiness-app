import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/pages/auth/sign_in.dart';
import 'package:skilled_business/views/pages/setting/help_And_Support.dart';
import 'package:skilled_business/views/responsive.dart';

import '../../../utils/app_colors.dart';
import '../privacy.dart';
import 'accountScreen.dart';
import 'billingScreen.dart';
import 'chooseMedia.dart';
import 'customWidgets.dart';

class SettingScreen extends StatefulWidget {
  @override
  _SettingScreenState createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          "Settings",
          style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: Get.width,
        padding: EdgeInsets.only(
            left: Responsive.isTablet(context) ? Get.width * 0.05 : 0,
            right: Responsive.isTablet(context) ? Get.width * 0.1 : 0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: Get.height * 0.01,
              ),
              CircleAvatar(
                backgroundColor: Colors.grey.withOpacity(0.3),
                child: Container(
                  child: Image.asset(
                    "assets/profilePic.png",
                    fit: BoxFit.cover,
                    height: Get.height * 0.08,
                    width: Get.width * 0.15,
                  ),
                ),
                radius: 58,
              ),
              SizedBox(
                height: Get.height * 0.02,
              ),
              const Text("Skilld",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                      color: grey900)),
              SizedBox(
                height: Get.height * 0.010,
              ),
              const Text(
                "@skilld",
                style: TextStyle(fontSize: 14, color: progressType),
              ),
              SizedBox(
                height: Get.height * 0.02,
              ),
              InkWell(
                  onTap: () {
                    Get.to(() => SocialMedia());
                  },
                  child: resizableButton(
                      HPadding: 16,
                      VPadding: 10,
                      border: 20,
                      name: "Follow us on social Media")),
              SizedBox(
                height: Get.height * 0.02,
              ),
              InkWell(
                  onTap: () {
                    Get.to(Account());
                  },
                  child: buildListTile("assets/user.png", "Account")),
              SizedBox(
                height: Get.height * 0.01,
              ),
              InkWell(
                  onTap: () {
                    Get.to(() => BillingScreen());
                  },
                  child: buildListTile("assets/wallet.png", "Billing")),
              SizedBox(
                height: Get.height * 0.01,
              ),
              InkWell(
                onTap: () {
                  Get.to(() => Privacy());
                  //Get.to(() => PrivacyAndTerms());
                },
                child: buildListTile("assets/Lock.png", "Privacy & Terms"),
              ),
              SizedBox(
                height: Get.height * 0.01,
              ),
              InkWell(
                  onTap: () {
                    Get.to(() => HelpAndSupportScreen());
                    // Get.to(Get.to(AboutScreen()));
                  },
                  child: buildListTile("assets/phone.png", "Help & Support")),
              SizedBox(height: Get.height * 0.01),
              InkWell(
                onTap: () {
                  Get.offAll(() => SignIn());
                  //Dialog

                  // showDialog(
                  //   context: context,
                  //   builder: (context) {
                  //     return AlertDialog(
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(15),
                  //       ),
                  //       actions: [
                  //         Container(
                  //           alignment: Alignment.center,
                  //           child: Column(
                  //             mainAxisAlignment: MainAxisAlignment.start,
                  //             children: [
                  //               SizedBox(
                  //                 height: Get.height * 0.02,
                  //               ),
                  //               Text(
                  //                 'CREATE AN ACCOUNT TO\nACCESS SETTINGS',
                  //                 textAlign: TextAlign.center,
                  //                 style: TextStyle(
                  //                   height: 2,
                  //                   letterSpacing: 2,
                  //                   fontWeight: FontWeight.w700,
                  //                   fontSize: 14,
                  //                 ),
                  //               ),
                  //               SizedBox(
                  //                 height: Get.height * 0.023,
                  //               ),
                  //               Container(
                  //                 margin:
                  //                     EdgeInsets.only(left: Get.width * 0.08),
                  //                 child: Image.asset(
                  //                   'assets/dialogImage.png',
                  //                   height: Get.height * 0.2,
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //         ),
                  //         Container(
                  //           margin: EdgeInsets.symmetric(
                  //             horizontal: Get.width * 0.08,
                  //             vertical: Get.height * 0.04,
                  //           ),
                  //           alignment: Alignment.center,
                  //           height: 56,
                  //           width: Get.width,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(15),
                  //             color: Color(0xffFBC799),
                  //           ),
                  //           child: Text(
                  //             'CREATE ACCOUNT',
                  //             style: TextStyle(
                  //                 fontSize: 14,
                  //                 fontWeight: FontWeight.w700,
                  //                 letterSpacing: 2),
                  //           ),
                  //         ),
                  //         InkWell(
                  //           onTap: () {
                  //             Get.back();
                  //           },
                  //           child: Row(
                  //             mainAxisAlignment: MainAxisAlignment.center,
                  //             children: [
                  //               Text(
                  //                 'Back To Home',
                  //                 style: TextStyle(
                  //                   fontSize: 12,
                  //                   letterSpacing: 2,
                  //                   fontWeight: FontWeight.w700,
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //         ),
                  //         SizedBox(
                  //           height: Get.height * 0.03,
                  //         )
                  //       ],
                  //     );
                  //   },
                  // );
                },
                child: buildListTile("assets/logout.png", "Logout"),
              ),
              const SizedBox(
                height: 10,
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget customDialog() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("CREATE AN ACCOUNT TO ACCESS SETTINGS"),
        Image.asset("assets/dialogImage.png"),
        resizableButton(
            HPadding: 20, VPadding: 20, border: 10, name: "Create Account")
      ],
    );
  }

  Widget buildListTile(String image, String text) => ListTile(
        leading: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            //shape: BoxShape.circle,
            borderRadius: BorderRadius.circular(15),
            color: const Color(0xffF4F4F5),
          ),
          child: Image.asset(image),
        ),
        title: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
        ),
      );
}
