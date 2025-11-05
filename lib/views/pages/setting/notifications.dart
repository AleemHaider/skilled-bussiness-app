import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/utils/app_colors.dart';
import 'package:skilled_business/views/pages/setting/tabbardata.dart';

import '../../../utils/app_colors.dart';
import '../../responsive.dart';

class Notifications extends StatefulWidget {
  @override
  _NotificationsState createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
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
          title: const Text(
            "Notifications",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: Responsive.isTablet(context) ? Get.width * 0.1 : 0),
          child: Column(
            children: [
              SizedBox(
                height: Get.height * 0.07,
              ),
              SizedBox(height: Get.height * 0.014),
              Row(
                children: [
                  SizedBox(
                    width: Responsive.isMobile(context)
                        ? Get.width * 0.45
                        : Get.width * 0.15,
                    child: const TabBar(
                      indicatorSize: TabBarIndicatorSize.label,
                      labelColor: Colors.black,
                      tabs: [Tab(text: "Direct"), Tab(text: "Overall")],
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {},
                    child: const Text("Mark all as read"),
                  ),
                  const SizedBox(width: 12),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const SizedBox(width: 16),
                  const Text(
                    "Today",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Expanded(
                // width: Get.width * 0.97,
                // height: Get.height * 0.51,
                child: Container(
                  // color: Colors.red,
                  child: TabBarView(
                    children: [
                      TabbarData(),
                      TabbarData(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
