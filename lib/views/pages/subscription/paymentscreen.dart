import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/app_colors.dart';
import 'freeTrial/credit_debit_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({Key? key}) : super(key: key);

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 40, right: 16, left: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: bgcolor,
                    child: Padding(
                      padding: EdgeInsets.only(left: 6),
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.black,
                        size: 15,
                      ),
                    ),
                  ),
                  Text(
                    'Add New Payment Method',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w700),
                  ),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: BGcolor,
                  )
                ],
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                'Choose Method',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(
              height: 24,
            ),
            Container(
              height: 68,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: gridscolor,
                  border: Border.all(color: payemntbg),
                  borderRadius: BorderRadius.circular(12)),
              margin: EdgeInsets.only(left: 16, right: 16),
              padding: EdgeInsets.only(top: 6),
              child: ListTile(
                onTap: () {
                  Get.to(
                    () => CreditDebitScreen(),
                  );
                },
                leading: Image(
                  image: AssetImage('assets/credit.png'),
                  height: 19.6,
                  width: 28,
                ),
                title: Text(
                  'Credit or Debit Card',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 15,
                ),
              ),
            ),
            SizedBox(
              height: 12,
            ),
            Container(
              height: 68,
              width: double.infinity,
              decoration: BoxDecoration(
                  border: Border.all(color: payemntbg),
                  color: gridscolor,
                  borderRadius: BorderRadius.circular(12)),
              margin: EdgeInsets.only(left: 16, right: 16),
              padding: EdgeInsets.only(top: 6),
              child: ListTile(
                leading: Image(
                  image: AssetImage('assets/paypal.png'),
                  height: 19.6,
                  width: 28,
                ),
                title: Text(
                  'PayPal',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 15,
                ),
              ),
            ),
            SizedBox(
              height: 12,
            ),
            Container(
              height: 68,
              width: double.infinity,
              decoration: BoxDecoration(
                  border: Border.all(color: payemntbg),
                  color: gridscolor,
                  borderRadius: BorderRadius.circular(12)),
              margin: EdgeInsets.only(left: 16, right: 16),
              padding: EdgeInsets.only(top: 6),
              child: ListTile(
                leading: Image(
                  image: AssetImage('assets/applepay.png'),
                  height: 19.6,
                  width: 28,
                ),
                title: Text(
                  'Apple Pay',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 15,
                ),
              ),
            ),
            SizedBox(
              height: 12,
            ),
            Container(
              height: 68,
              width: double.infinity,
              decoration: BoxDecoration(
                  border: Border.all(color: payemntbg),
                  color: gridscolor,
                  borderRadius: BorderRadius.circular(12)),
              margin: EdgeInsets.only(left: 16, right: 16),
              padding: EdgeInsets.only(top: 6),
              child: ListTile(
                leading: Image(
                  image: AssetImage('assets/rangbarang.png'),
                  height: 19.6,
                  width: 28,
                ),
                title: Text(
                  'Google Pay',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
