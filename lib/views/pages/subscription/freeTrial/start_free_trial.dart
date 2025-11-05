import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/controllers/navigation_controller.dart';
import 'package:skilled_business/views/responsive.dart';
import 'package:skilled_business/views/widgets/custom_button.dart';

import '../../../../utils/app_colors.dart';

class FreeTrialGS2 extends StatefulWidget {
  const FreeTrialGS2({Key? key}) : super(key: key);

  @override
  _FreeTrialGS2State createState() => _FreeTrialGS2State();
}

class _FreeTrialGS2State extends State<FreeTrialGS2> {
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
          title: const Text(
            "",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Responsive.isTablet(context)
              ? Padding(
                  padding: EdgeInsets.only(
                    top: Get.height * 0.1,
                    right: Get.width * 0.1,
                    left: Get.width * 0.05,
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              flex: 4,
                              child: Padding(
                                  padding:
                                      EdgeInsets.only(top: Get.height * 0.065),
                                  child: _TextDetails())),
                          Expanded(flex: 6, child: _ImageW()),
                        ],
                      ),
                      const Spacer(),
                      _GetStartedButton(),
                      SizedBox(
                        height: Get.height * 0.1,
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    Expanded(
                      flex: 3,
                      child: _ImageW(),
                    ),
                    Expanded(
                      child: _TextDetails(),
                    ),
                    Expanded(
                      child: _GetStartedButton(),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _ImageW extends StatelessWidget {
  const _ImageW({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      margin: Responsive.isTablet(context)
          ? EdgeInsets.only(left: Get.width * 0.15, top: Get.width * 0.03)
          : EdgeInsets.only(
              left: Get.width * 0.22,
              top: Get.height * 0.05,
            ),
      child: Image.asset(
        'assets/img_7.png',
      ),
    );
  }
}

class _GetStartedButton extends StatelessWidget {
  const _GetStartedButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      margin: EdgeInsets.only(
        left: Responsive.isTablet(context) ? 0 : 15,
        right: 15,
      ),
      child: CustomButton(
        text: "GET STARTED",
        funct: () {
          final NavController _controller = Get.find();

          _controller.updateSubscriptionIndex(4);

          // Get.to(
          //   () => PaymentMethod(isShow: false),
          // );
        },
      ),
    );
  }
}

class _TextDetails extends StatelessWidget {
  const _TextDetails({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: Responsive.isTablet(context)
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Container(
          alignment: Responsive.isTablet(context)
              ? Alignment.topLeft
              : Alignment.center,
          child: Text(
            'Start Your Free Trial',
            style: TextStyle(
              fontSize: Responsive.isTablet(context) ? 22 : Get.height * 0.035,
              color: grey900,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (Responsive.isTablet(context)) const SizedBox(height: 12),
        if (Responsive.isMobile(context))
          const SizedBox(
            height: 16,
          ),
        Container(
          alignment: Alignment.topCenter,
          margin: EdgeInsets.symmetric(
              horizontal: Responsive.isTablet(context) ? 0 : 15),
          child: Text(
            'Start today with a free 90 days trial of our enterprise package, to see how you can advertise with Skilld Business. After 90 days, you will be automatically switched to our free basic plan until you renew.',
            style: TextStyle(
              fontSize: Get.height * 0.018,
              color: grey800,
              height: Responsive.isTablet(context) ? 1.5 : 1,
              fontWeight: FontWeight.w400,
            ),
            textAlign: Responsive.isTablet(context)
                ? TextAlign.start
                : TextAlign.center,
          ),
        ),
      ],
    );
  }
}
