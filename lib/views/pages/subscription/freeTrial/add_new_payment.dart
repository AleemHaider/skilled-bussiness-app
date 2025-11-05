import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/responsive.dart';

import '../../../../controllers/navigation_controller.dart';
import '../../../../utils/app_colors.dart';

class AddNewPaymentMethod extends StatefulWidget {
  const AddNewPaymentMethod({Key? key}) : super(key: key);

  @override
  _AddNewPaymentMethodState createState() => _AddNewPaymentMethodState();
}

class _AddNewPaymentMethodState extends State<AddNewPaymentMethod> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final NavController controller = Get.find();
        controller.updateSubscriptionIndex(controller.subscriptionIndex - 1);

        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: (Responsive.isTablet(context))
              ? null
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () {
                      final NavController controller = Get.find();
                      controller.updateSubscriptionIndex(
                          controller.subscriptionIndex - 1);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: backButtonColor),
                      child: const Center(
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.black,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                ),
          title: const Text(
            "Add New Payment Method",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
                right: Responsive.isTablet(context) ? Get.width * 0.1 : 0,
                left: Responsive.isTablet(context) ? Get.width * 0.025 : 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10, right: 16, left: 16),
                  child: Row(
                    mainAxisAlignment: Responsive.isTablet(context)
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Add New Payment Method',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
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
                  height: Get.height * 0.033,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 16),
                  child: Text(
                    'Choose Method',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(
                  height: Get.height * 0.02,
                ),
                Container(
                  height: 68,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: gridscolor,
                      border: Border.all(color: payemntbg),
                      borderRadius: BorderRadius.circular(12)),
                  margin: const EdgeInsets.only(left: 16, right: 16),
                  padding: const EdgeInsets.only(top: 6),
                  child: ListTile(
                    onTap: () {
                      final NavController _controller = Get.find();

                      _controller.updateSubscriptionIndex(6);
                    },
                    leading: const Image(
                      image: AssetImage('assets/credit.png'),
                      height: 19.6,
                      width: 28,
                    ),
                    title: const Text(
                      'Credit or Debit Card',
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Container(
                  height: 68,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      border: Border.all(color: payemntbg),
                      color: gridscolor,
                      borderRadius: BorderRadius.circular(12)),
                  margin: const EdgeInsets.only(left: 16, right: 16),
                  padding: const EdgeInsets.only(top: 6),
                  child: const ListTile(
                    leading: Image(
                      image: AssetImage('assets/paypal.png'),
                      height: 19.6,
                      width: 28,
                    ),
                    title: Text(
                      'PayPal',
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Container(
                  height: 68,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      border: Border.all(color: payemntbg),
                      color: gridscolor,
                      borderRadius: BorderRadius.circular(12)),
                  margin: const EdgeInsets.only(left: 16, right: 16),
                  padding: const EdgeInsets.only(top: 6),
                  child: const ListTile(
                    leading: Image(
                      image: AssetImage('assets/applepay.png'),
                      height: 19.6,
                      width: 28,
                    ),
                    title: Text(
                      'Apple Pay',
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Container(
                  height: 68,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      border: Border.all(color: payemntbg),
                      color: gridscolor,
                      borderRadius: BorderRadius.circular(12)),
                  margin: const EdgeInsets.only(left: 16, right: 16),
                  padding: const EdgeInsets.only(top: 6),
                  child: const ListTile(
                    leading: Image(
                      image: AssetImage('assets/rangbarang.png'),
                      height: 19.6,
                      width: 28,
                    ),
                    title: Text(
                      'Google Pay',
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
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
        ),
      ),
    );
  }
}
