import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/pages/setting/changPassword.dart';
import 'package:skilled_business/views/responsive.dart';

import '../../../utils/app_colors.dart';
import 'companyInformation.dart';

class Account extends StatefulWidget {
  @override
  _AccountState createState() => _AccountState();
}

class _AccountState extends State<Account> {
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
          "Account",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: Responsive.isTablet(context)
            ? EdgeInsets.only(
                right: Get.width * 0.1,
                left: Get.width * 0.15,
                top: Get.height * 0.1)
            : EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            InkWell(
                onTap: () {
                  Get.to(AccountDetail());
                },
                child: buildListTile(
                    "assets/Information.png", "Company Information", "")),
            SizedBox(
              height: Get.height * 0.02,
            ),
            InkWell(
              onTap: () {},
              child: buildListTile("assets/Secure.png", "Verify Account",
                  "Verified accounts have blue checkmarks next to their name  so that it can be understand this is verified"),
            ),
            SizedBox(
              height: Get.height * 0.02,
            ),
            InkWell(
              onTap: () {
                Get.to(() => ChangePassword());
              },
              child: buildListTile("assets/Lock.png", "Change Password",
                  "It’s good idea to use strong password"),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({
    Key? key,
    required this.onTap,
    required this.iconPath,
    required this.label,
    this.desc = '',
  }) : super(key: key);

  final VoidCallback onTap;
  final String iconPath, label, desc;

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                //shape: BoxShape.circle,
                borderRadius: BorderRadius.circular(15),
                color: Color(0xffF4F4F5),
              ),
              child: Image.asset(
                iconPath,
                fit: BoxFit.cover,
                height: 26,
                width: 26,
              ),
            ),
            const SizedBox(
              width: 12,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                Text(
                  desc,
                  style: TextStyle(color: Colors.grey[500], fontSize: 12),
                ),
              ],
            )
          ],
        ));
  }
}

Widget buildListTile(String icon, String text, String disc) => ListTile(
      leading: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          //shape: BoxShape.circle,
          borderRadius: BorderRadius.circular(15),
          color: Color(0xffF4F4F5),
        ),
        child: Image.asset(
          icon,
          fit: BoxFit.cover,
          height: Get.height * 0.14,
        ),
      ),
      title: Text(
        text,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        disc,
        style: TextStyle(fontSize: 12),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 15,
      ),
    );
