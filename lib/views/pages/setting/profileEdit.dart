import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/app_colors.dart';
import '../../responsive.dart';
import 'customWidgets.dart';

class EditedProfile extends StatefulWidget {
  @override
  _EditedProfileState createState() => _EditedProfileState();
}

class _EditedProfileState extends State<EditedProfile> {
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
          "Profile Edit",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20, top: 20),
              child: Text(
                "Cancel",
                style: TextStyle(color: Colors.black, fontSize: 14),
              ),
            ),
          )
        ],
        centerTitle: true,
      ),
      body: Container(
        padding: Responsive.isTablet(context)
            ? EdgeInsets.only(
                right: Get.width * 0.1,
                left: Get.width * 0.15,
              )
            : EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        width: Get.width,
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (Responsive.isTablet(context))
                SizedBox(
                  height: Get.height * 0.1,
                ),
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.grey.withOpacity(0.3),
                    radius: Get.height * 0.09,
                    child: Container(
                      child: Image.asset(
                        "assets/profilePic.png",
                        fit: BoxFit.cover,
                        height: Get.height * 0.1,
                        width: Get.width * 0.17,
                      ),
                    ),
                    //backgroundImage: AssetImage("assets/profilePic.png" ),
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
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: Get.height * 0.04,
                    ),
                    Text("Company Name"),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),
                    customTextField(text: "Skilled"),
                    SizedBox(
                      height: Get.height * 0.02,
                    ),
                    Text("Username"),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),
                    customTextField(text: "@skilled"),
                    SizedBox(
                      height: Get.height * 0.02,
                    ),
                    Text("Email address"),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),
                    customTextField(text: "contactskilled@gmail.com"),
                    SizedBox(
                      height: Get.height * 0.02,
                    ),
                    Text("Website"),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),
                    customTextField(text: "www.skilldcareerpath.com"),
                    SizedBox(
                      height: Get.height * 0.04,
                    ),
                    InkWell(
                        onTap: () {},
                        child: customButton("Save changes", buttonColor)),
                    SizedBox(
                      height: Get.height * 0.12,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
