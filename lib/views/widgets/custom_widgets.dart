import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/app_colors.dart';

Widget customBackButton([VoidCallback? onTap]) {
  return InkWell(
    onTap: onTap ??
        () {
          Get.back();
        },
    child: Container(
      margin: const EdgeInsets.only(bottom: 20, top: 5),
      padding: const EdgeInsets.all(12),
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: greyColor,
      ),
      child: Container(
        margin: const EdgeInsets.all(2.5),
        child: Image.asset(
          'assets/arrowBack.png',
        ),
      ),
    ),
  );
}

Container resizableButton(
    {required double HPadding,
    required double VPadding,
    required double border,
    required String name}) {
  return Container(
    decoration: BoxDecoration(
      color: Color(0xffFBC799),
      borderRadius: BorderRadius.circular(border),
    ),
    padding: EdgeInsets.symmetric(horizontal: HPadding, vertical: VPadding),
    child: Text(name),
  );
}
