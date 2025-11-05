import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/app_colors.dart';

class AboutScreen extends StatefulWidget {
  @override
  _AboutScreenState createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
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
          "About Us",
          style: TextStyle(
              color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: Get.width,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SizedBox(
            //   height: Get.height * 0.03,
            // ),
            Text(
              "Skilld: Empowered to\nDiscover",
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: Get.height * 0.04),
            ),
            SizedBox(
              height: Get.height * 0.01,
            ),
            Text(
                "Our aim is to inspire young people to be able to  research and learn about career path options. Young people will also learn soft skills (such as problem-solving, critical thinking and teamwork) and hard skills like (cloud computing, video production and people managment).",
                style: TextStyle(
                  fontSize: 14,
                  color: aboutTextColor,
                  height: 1.2, // the height between text, default is null
                )),
            SizedBox(
              height: Get.height * 0.01,
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Text("About Us",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            SizedBox(
              height: Get.height * 0.01,
            ),
            Image.asset(
              "assets/image2.png",
              width: Get.width,
              height: Get.height * 0.22,
              fit: BoxFit.fill,
            ),
            SizedBox(
              height: Get.height * 0.02,
            ),
            Container(
              decoration: BoxDecoration(
                  color: backButtonColor,
                  borderRadius: BorderRadius.circular(7)),
              width: Get.width,
              padding: EdgeInsets.symmetric(
                  horizontal: 20, vertical: Get.height * 0.022),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "How do I find out more about Skilld?",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(
                    height: Get.height * 0.01,
                  ),
                  Text(
                    "Go to www.skilldcareerpath.com or follow us on social media.",
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(
                    height: Get.height * 0.02,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildContainer("assets/tiktok.png"),
                      buildContainer("assets/twitter.png"),
                      buildContainer("assets/insta.png"),
                      buildContainer("assets/youtube.png")
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container buildContainer(String image) {
    return Container(
      height: Get.height * 0.054,
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: Image.asset(
        image,
      ),
    );
  }
}
