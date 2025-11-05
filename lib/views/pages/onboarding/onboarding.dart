import 'package:flutter/material.dart';
import 'package:flutter_onboard/flutter_onboard.dart';
import 'package:get/get.dart';
import 'package:skilled_business/views/pages/auth/sign_in.dart';
import 'package:skilled_business/views/pages/bottom_navigation/bottom_navigation.dart';
import 'package:skilled_business/views/pages/onboarding/onboarding_widget.dart'
    as o;
import 'package:skilled_business/views/responsive.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_const.dart';
import '../../../views/widgets/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  void _onNextTap(OnBoardState onBoardState) {
    if (!onBoardState.isLastPage) {
      _pageController.animateToPage(
        onBoardState.page + 1,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOutSine,
      );
    } else {
      //print("nextButton pressed");
    }
  }

  final List<OnBoardModel> onBoardData = [
    const OnBoardModel(
      title: AppConst.NBOARDING_1_TEXT,
      description: AppConst.ONBOARDING_1_SUB_TEXT,
      imgUrl: "assets/onboarding/onboarding1.png",
    ),
    const OnBoardModel(
      title: AppConst.ONBOARDING_2_TEXT,
      description: AppConst.ONBOARDING_2_SUB_TEXT,
      imgUrl: 'assets/onboarding/onboarding2.png',
    ),
    const OnBoardModel(
      title: AppConst.ONBOARDING_3_TEXT,
      description: AppConst.ONBOARDING_3_SUB_TEXT,
      imgUrl: 'assets/onboarding/onboarding3.png',
    ),
    const OnBoardModel(
      title: AppConst.ONBOARDING_4_TEXT,
      description: AppConst.ONBOARDING_4_SUB_TEXT,
      imgUrl: 'assets/onboarding/onboarding4.png',
    ),
    const OnBoardModel(
      title: AppConst.ONBOARDING_5_TEXT,
      description: AppConst.ONBOARDING_5_SUB_TEXT,
      imgUrl: 'assets/onboarding/onboarding5.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal:
                    Responsive.isTablet(context) ? Get.width * 0.25 : 0),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: Get.height * 0.85,
                  // color: Colors.amber,
                  child: o.OnBoard(
                    onBoardData: onBoardData,
                    pageController: _pageController,
                    titleStyles: const TextStyle(
                      color: textColor,
                      fontSize: 38.0,
                      fontWeight: FontWeight.w600,
                    ),
                    skipButton: const Text(""),
                    descriptionStyles: const TextStyle(
                      color: textColor,
                      fontSize: 17.0,
                    ),
                    pageIndicatorStyle: const PageIndicatorStyle(
                      activeColor: blueColor,
                      width: 70,
                      inactiveColor: Color(0xffE8E9EA),
                      activeSize: Size(10, 10),
                      inactiveSize: Size(8, 8),
                    ),
                    nextButton: OnBoardConsumer(
                      builder: (context, ref, child) {
                        final state = ref.watch(onBoardStateProvider);
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          child: CustomButton(
                            text: state.isLastPage ? 'GET STARTED' : 'NEXT',
                            funct: () {
                              state.isLastPage ? Get.to(() => SignIn()) : null;
                              _onNextTap(state);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account ? ",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(() => SignIn());
                      },
                      child: const Text(
                        "Log in",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: blueColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 22,
                ),
                TextButton(
                  onPressed: () {
                    Get.to(
                      () => BottomNavigation(),
                    );
                  },
                  child: const Text(
                    "Continue as a guest",
                    style: TextStyle(fontSize: 16, color: grey900),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: Get.height * 0.07,
            right: Responsive.isTablet(context) ? 42 : 13,
            child: InkWell(
              onTap: () {
                Get.to(() => SignIn());
              },
              child: const Text(
                'Skip',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff494F58),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
