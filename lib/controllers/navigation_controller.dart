import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../views/pages/subscription/freeTrial/freetrial_getstarted.dart';

class NavController extends GetxController {
  int _userAnalyticsIndex = 0;
  int _subscriptionIndex = 0;
  Widget subscriptionTabPage = const FreeTrialGetStarted();

  int get userAnalyticsIndex => _userAnalyticsIndex;
  int get subscriptionIndex => _subscriptionIndex;

  void updateSubscriptionTabPage(Widget page) {
    subscriptionTabPage = page;
    update();
  }

  void updateUserAnayticIndex(int index) {
    _userAnalyticsIndex = index;
    update();
  }

  void updateSubscriptionIndex(int index) {
    if (index >= 0) {
      _subscriptionIndex = index;
      update();
    }
  }
}
