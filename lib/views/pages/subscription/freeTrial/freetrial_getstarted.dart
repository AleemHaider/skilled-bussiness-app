import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/controllers/navigation_controller.dart';
import 'package:skilled_business/views/responsive.dart';

import '../../../../utils/app_colors.dart';
import '../../../../views/widgets/custom_button.dart';

class FreeTrialGetStarted extends StatefulWidget {
  const FreeTrialGetStarted({Key? key}) : super(key: key);

  @override
  _FreeTrialGetStartedState createState() => _FreeTrialGetStartedState();
}

class _FreeTrialGetStartedState extends State<FreeTrialGetStarted> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(
                vertical: Responsive.isTablet(context) ? Get.height * 0.1 : 0,
                horizontal: Responsive.isTablet(context) ? 32 : 16),
            child: Responsive.isMobile(context)
                ? SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: Get.height * 0.06,
                        ),
                        _VideoBar(),
                        SizedBox(
                          height: Get.height * 0.03,
                        ),
                        _DetailsBar(),
                        CustomButton(
                          text: "GET STARTED",
                          funct: () {
                            // Get.to(
                            //   () => SubscriptionPlans(),
                            // );
                            final NavController _controller = Get.find();
                            _controller.updateSubscriptionIndex(1);
                          },
                        ),
                      ],
                    ),
                  )
                : // widgets structure for tablet layout
                Row(children: [
                    Expanded(flex: 5, child: _DetailsBar()),
                    const SizedBox(
                      width: 16,
                    ),
                    Expanded(
                        flex: 6,
                        child: Column(
                          children: [
                            _VideoBar(),
                            const SizedBox(
                              height: 22,
                            ),
                            CustomButton(
                              text: "GET STARTED",
                              funct: () {
                                final NavController _controller = Get.find();
                                _controller.updateSubscriptionIndex(1);
                              },
                            ),
                          ],
                        )),
                    const SizedBox(width: 16),
                  ]),
          ),
        ),
      ),
    );
  }
}

class _DetailsBar extends StatelessWidget {
  const _DetailsBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
              right: Responsive.isTablet(context) ? Get.width * 0.1 : 0),
          child: Text(
            'How you can use Skilld Business?',
            style: TextStyle(
              fontSize: Responsive.isTablet(context) ? 22 : Get.height * 0.032,
              color: Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(
          height: Get.height * 0.019,
        ),
        const Text(
          'Advertising your business with Skilld has many advantages. Watch the video above for further details.',
          style: TextStyle(
              fontSize: 14,
              color: Color(0xff494F58),
              fontWeight: FontWeight.w400),
        ),
        SizedBox(
          height: Responsive.isTablet(context)
              ? Get.height * 0.05
              : Get.height * 0.021,
        ),
        Row(
          children: [
            Container(
              height: 8,
              width: 8,
              decoration: const BoxDecoration(
                  color: buttoncolor, shape: BoxShape.circle),
            ),
            SizedBox(
              width: 12,
            ),
            InkWell(
              // onTap: () {
              //   Get.to(()=>);
              //   Get.to(
              //     () => BottomForTrailScreen(
              //       index: 3,
              //     ),
              //   );
              // },
              child: const Text(
                'More targetted audience',
                style: TextStyle(
                    fontSize: 14, color: grey900, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 12,
        ),
        Row(
          children: [
            Container(
              height: 8,
              width: 8,
              decoration: const BoxDecoration(
                  color: buttoncolor, shape: BoxShape.circle),
            ),
            SizedBox(
              width: 12,
            ),
            InkWell(
              // onTap: () {
              //   Get.to(
              //     () => BottomForComapanyFreeTrail(
              //       index: 3,
              //     ),
              //   );
              // },
              child: const Text(
                'See detailed user analytics',
                style: TextStyle(
                    fontSize: 14, color: grey900, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 12,
        ),
        Row(
          children: [
            Container(
              height: 8,
              width: 8,
              decoration:
                  BoxDecoration(color: buttoncolor, shape: BoxShape.circle),
            ),
            SizedBox(
              width: 12,
            ),
            const Text(
              'Younger target audience',
              style: TextStyle(
                  fontSize: 14, color: grey900, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        SizedBox(
          height: 12,
        ),
        Row(
          children: [
            Container(
              height: 8,
              width: 8,
              decoration: const BoxDecoration(
                  color: buttoncolor, shape: BoxShape.circle),
            ),
            SizedBox(
              width: 12,
            ),
            const Text(
              'Affordable, simple payments',
              style: TextStyle(
                  fontSize: 14, color: grey900, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        SizedBox(
          height: Get.height * 0.070,
        ),
      ],
    );
  }
}

class _VideoBar extends StatelessWidget {
  const _VideoBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height:
          Responsive.isTablet(context) ? Get.height * 0.4 : Get.height * 0.24,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.0),
        child: Image.asset(
          "assets/videoscreen.png",
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
