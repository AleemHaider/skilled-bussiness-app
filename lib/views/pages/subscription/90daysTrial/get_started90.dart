import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';

class TrialScreen_2 extends StatefulWidget {
  const TrialScreen_2({Key? key}) : super(key: key);

  @override
  _TrialScreen_2State createState() => _TrialScreen_2State();
}

class _TrialScreen_2State extends State<TrialScreen_2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(
              top: 119,
              right: 15,
              left: 96,
            ),
            height: 306,
            width: 264,
            child: Image(
              image: AssetImage('assets/img_7.png'),
            ),
          ),
          Container(
              margin: EdgeInsets.only(right: 23, left: 23, bottom: 28),
              child: Text(
                'Would you like to change\nyour subscription?',
                style: TextStyle(fontSize: 26, color: Colors.black),
              )),
          Container(
              margin: EdgeInsets.only(right: 16, left: 16, bottom: 73),
              child: Text(
                'If you’re looking to keep advertising with us, but change your subscription, select your plan below.',
                style: TextStyle(fontSize: 14, color: Color(0xff494F58)),
              )),
          Container(
            margin: EdgeInsets.only(
              right: 16,
              left: 16,
            ),
            child: MaterialButton(
                onPressed: () {
                  //Get.to(()=> TrialScreen_2(),);
                },
                minWidth: double.infinity,
                height: 62,
                color: buttoncolor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'SELECT PLAN',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: Colors.black),
                )),
          ),
        ],
      ),
    );
  }
}
