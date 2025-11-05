import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/responsive.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/app_colors.dart';

class SocialMedia extends StatefulWidget {
  @override
  _SocialMediaState createState() => _SocialMediaState();
}

class _SocialMediaState extends State<SocialMedia> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          leadingWidth: Responsive.isTablet(context) ? 120 : 56,
          leading: Padding(
            padding:
                EdgeInsets.only(left: Responsive.isTablet(context) ? 12 : 0),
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
            "Social Media",
            style: TextStyle(color: Colors.black),
          ),
          // actions: [
          //   Padding(
          //     padding: const EdgeInsets.only(right: 20, top: 20),
          //     child: Text(
          //       "Cancel",
          //       style: TextStyle(color: Colors.black,fontSize: ),
          //     ),
          //   )
          // ],
          centerTitle: true,
        ),
        body: SafeArea(
          child: Container(
            width: Get.width,
            padding: Responsive.isTablet(context)
                ? EdgeInsets.symmetric(horizontal: Get.width * 0.1)
                : EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (Responsive.isTablet(context))
                  SizedBox(
                    height: Get.height * 0.05,
                  ),
                Align(
                  alignment: Responsive.isTablet(context)
                      ? Alignment.center
                      : Alignment.centerLeft,
                  child: Text(
                    "You can Follow us ",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(
                  height: 12,
                ),
                InkWell(
                  onTap: () {},
                  child: buildChooseMediaTile(
                    'https://www.tiktok.com/@skilld_ltd',
                    "assets/tiktok.png",
                    "TikTok",
                  ),
                ),
                SizedBox(
                  height: 12,
                ),
                buildChooseMediaTile(
                  'https://twitter.com/@skilld_ltd',
                  "assets/twitter.png",
                  "Twitter",
                ),
                SizedBox(
                  height: 12,
                ),
                buildChooseMediaTile(
                  'https://www.youtube.com/@skilld_ltd',
                  "assets/youtube.png",
                  "Youtube",
                ),
                SizedBox(
                  height: 12,
                ),
                buildChooseMediaTile(
                  'https://www.instagram.com/@skilld_ltd',
                  "assets/insta.png",
                  "Instagram",
                ),
              ],
            ),
          ),
        ));
  }

  Widget buildChooseMediaTile(String url, String image, String text) {
    return GestureDetector(
      onTap: () async {
        if (await canLaunch(url)) {
          await launch(url, forceSafariVC: false);
        } else {
          print('Not Found');
        }
      },
      child: ListTile(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          tileColor: backButtonColor,
          leading: Container(
            decoration:
                BoxDecoration(shape: BoxShape.circle, color: Colors.white),
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Container(
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Text(
            text,
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          trailing: Container(
            child: Image.asset(
              "assets/chooseTileIcon.png",
              height: 38,
            ),
          )),
    );
  }
}
