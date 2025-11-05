import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/app_colors.dart';

Widget circularContainer({String? image}) {
  return Container(
    padding: EdgeInsets.all(9),
    height: 44,
    width: 44,
    decoration: BoxDecoration(
      color: lightGreyColor,
      borderRadius: BorderRadius.circular(50),
    ),
    child: Image.asset(
      image!,
    ),
  );
}

Widget analyticsAndPosts({
  String? title,
  String? title1,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    height: 60,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(width: 1, color: whiteGreyColor),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title!,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
            Text(
              title1!,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: unSelectedBottomColor,
              ),
            )
          ],
        ),
        Image.asset(
          'assets/arrow forward.png',
          height: 10,
          width: 5,
        ),
      ],
    ),
  );
}

Widget RowWidget({String? image, String? title}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      InkWell(
        onTap: () {
          Get.back();
        },
        child: Container(
          padding: EdgeInsets.all(12),
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: girdeViewBorder,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Image.asset(
            image!,
          ),
        ),
      ),
      Text(
        title!,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 18,
          color: textColor,
        ),
      ),
      Container(
        padding: EdgeInsets.all(12),
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: BGcolor,
          borderRadius: BorderRadius.circular(50),
        ),
      ),
    ],
  );
}
