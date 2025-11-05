import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/bill_history_model.dart';
import '../../../utils/app_colors.dart';
import '../../responsive.dart';

class Billing_History extends StatefulWidget {
  @override
  _Billing_HistoryState createState() => _Billing_HistoryState();
}

class _Billing_HistoryState extends State<Billing_History> {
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
                decoration: BoxDecoration(
                    shape: BoxShape.circle, color: backButtonColor),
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
            "Billing History",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: Responsive.isTablet(context)
              ? EdgeInsets.only(
                  right: Get.width * 0.1,
                  left: Get.width * 0.15,
                )
              : EdgeInsets.only(),
          child: ListView.builder(
              padding: EdgeInsets.only(
                  top: Responsive.isTablet(context) ? Get.height * 0.1 : 0),
              itemCount: billHistory.length,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  width: Get.width,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                billHistory[index].method.toString(),
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w500),
                              ),
                              SizedBox(
                                height: Get.height * 0.01,
                              ),
                              Text(
                                billHistory[index].paymethod.toString(),
                                style: TextStyle(
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                billHistory[index].price.toString(),
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w500),
                              ),
                              SizedBox(
                                height: Get.height * 0.01,
                              ),
                              Text(
                                billHistory[index].time.toString(),
                                style: TextStyle(
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      Divider(),
                    ],
                  ),
                );
              }),
        ));
  }
}
