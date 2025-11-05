import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/utils/app_colors.dart';

class CustomButtonWithFunction extends StatelessWidget {
  CustomButtonWithFunction({Key? key, this.text, this.funct}) : super(key: key);
  String? text;
  Function? funct;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      height: 55,
      width: double.infinity,
      child: RaisedButton(
        color: primaryColor,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        onPressed: () {
          funct!();
        },
        child: Text(
          text!,
          style: const TextStyle(
            letterSpacing: 2,
            color: textColor,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  CustomButton({Key? key, this.text, this.funct}) : super(key: key);
  String? text;
  Function? funct;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: Get.height * 0.023),
      height: 60,
      width: double.infinity,
      child: RaisedButton(
        color: primaryColor,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        onPressed: () {
          funct!();
        },
        child: Text(
          text!,
          style: TextStyle(
            letterSpacing: 2,
            color: textColor,
            fontSize: Get.height * 0.02,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
