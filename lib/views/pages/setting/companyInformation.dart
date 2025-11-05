import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/responsive.dart';

import '../../../utils/app_colors.dart';
import 'profileEdit.dart';

class AccountDetail extends StatefulWidget {
  @override
  _AccountDetailState createState() => _AccountDetailState();
}

class _AccountDetailState extends State<AccountDetail> {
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
          "Company Information",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          InkWell(
              onTap: () {
                Get.to(EditedProfile());
              },
              child: Image.asset("assets/edit.png", width: 16)),
          InkWell(
            onTap: () {
              Get.to(EditedProfile());
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20, top: 20),
              child: Text(
                " Edit",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w500),
              ),
            ),
          )
        ],
        centerTitle: true,
      ),
      body: Container(
        width: Get.width,
        padding: Responsive.isTablet(context)
            ? EdgeInsets.only(
                right: Get.width * 0.1,
                left: Get.width * 0.15,
                top: Get.height * 0.1)
            : EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 66,
                  backgroundColor: Colors.grey.withOpacity(0.3),
                  child: Container(
                    child: Image.asset(
                      "assets/profilePic.png",
                      fit: BoxFit.cover,
                      height: Get.height * 0.1,
                      width: Get.width * 0.17,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                      color: Colors.white, shape: BoxShape.circle),
                  child: Container(
                    padding: EdgeInsets.all(7),
                    decoration: BoxDecoration(
                        color: buttonColor, shape: BoxShape.circle),
                    child: Image.asset(
                      "assets/Camera.png",
                      fit: BoxFit.cover,
                      height: Get.height * 0.03,
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: Get.height * 0.02,
            ),
            buildListTile("assets/user.png", "Company Name", "Skilld"),
            buildListTile("assets/pad.png", "Username", "@skilld"),
            buildListTile(
                "assets/mail.png", "Email", "contactskilld@gmail.com"),
            buildListTile(
                "assets/Mask Group.png", "Website", "www.skilldcareerpath.com"),
          ],
        ),
      ),
    );
  }
}

Widget buildListTile(String icon, String title, String subtitle) => ListTile(
      leading: Container(
        height: 50,
        width: 50,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          //shape: BoxShape.circle,
          borderRadius: BorderRadius.circular(15),
          color: Color(0xffF4F4F5),
        ),
        child: Container(child: Image.asset(icon)),
      ),
      title: Text(
        title,
        style: TextStyle(fontSize: 14, color: Colors.grey),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
            fontSize: 18, fontWeight: FontWeight.w500, color: Colors.black),
      ),
    );
