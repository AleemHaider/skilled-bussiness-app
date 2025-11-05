import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/controllers/create_post_controller.dart';
import 'package:skilled_business/controllers/navigation_controller.dart';
import 'package:skilled_business/utils/app_Colors.dart';
import 'package:skilled_business/views/pages/analytics/analytics.dart';
import 'package:skilled_business/views/pages/bottom_navigation/home.dart';
import 'package:skilled_business/views/pages/creat_post/myhome.dart';
import 'package:skilled_business/views/pages/setting/settingPage.dart';

import '../../responsive.dart';
import '../../widgets/alll_widgets.dart';
import '../analytics/post_analytics.dart';
import '../analytics/user_analytics.dart';
import '../promotion/promotion_thanku.dart';
import '../subscription/freeTrial/add_new_payment.dart';
import '../subscription/freeTrial/checkoutdepit.dart';
import '../subscription/freeTrial/credit_debit_screen.dart';
import '../subscription/freeTrial/freetrial_getstarted.dart';
import '../subscription/freeTrial/payment_methods.dart';
import '../subscription/freeTrial/start_free_trial.dart';
import '../subscription/freeTrial/subscriptionconfirmedscreen.dart';
import '../subscription/subscriptionplans.dart';
import '../subscription/trialscreen.dart';

List<Widget> analyticPages = [
  const Analytics(),
  const UserAnalytics(),
  PostAnalytics(),
];

List<Widget> subscriptionPages = [
  const FreeTrialGetStarted(),
  const SubscriptionPlans(),
  Promotion_Thankyou(),
  const FreeTrialGS2(),
  PaymentMethod(
    isShow: false,
  ),
  const AddNewPaymentMethod(),
  const CreditDebitScreen(),
  PaymentMethod(isShow: true),
  Checkoutdepit(),
  SubscriptionConfirmedScreen(),
  const Trialscreen(),
  SubscriptionConfirmedScreen(
    title: "Payment Confirmed",
  ),
];

// ignore: must_be_immutable
class BottomNavigation extends StatefulWidget {
  BottomNavigation({Key? key, this.index = 0}) : super(key: key);
  int index;

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  @override
  void initState() {
    super.initState();
    // ignore: unused_local_variable
    final controller = Get.put(CreatePostController());
  }

  @override
  Widget build(BuildContext context) {
    final NavController controller = Get.find();
    print(controller.subscriptionTabPage.toString());
    return Responsive.isMobile(context)
        ? _BottomNavMobile(
            index: widget.index,
          )
        : _BottomNavTablet(
            index: widget.index,
          );
  }
}

// ignore: must_be_immutable
class _BottomNavMobile extends StatefulWidget {
  _BottomNavMobile({
    Key? key,
    this.index = 0,
  }) : super(key: key);
  int index;

  @override
  State<_BottomNavMobile> createState() => _BottomNavMobileState();
}

class _BottomNavMobileState extends State<_BottomNavMobile> {
  int _selectedIndex = 0;
  final List<Widget> _widgetOptions = <Widget>[
    const Home(),
    const Analytics(),
    Myhome(
      index: 2,
      showBottomNavigatioBar: true,
      postDataOfImage: null,
      postDataOfVideo: null,
      isVideo: false,
    ),
    const FreeTrialGetStarted(),
    SettingScreen(),
  ];

  void _onItemTapped(int index) {
    final NavController controller = Get.find();
    controller.updateSubscriptionIndex(0);
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.index;
    print(_selectedIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        elevation: 5,
        selectedItemColor: textColor,
        // unselectedFontSize: 12,
        unselectedItemColor: unSelectedBottomColor,
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        // selectedFontSize: 14,
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              _selectedIndex == 0 ? 'assets/Home.png' : 'assets/Polygon 1.png',
              scale: 4,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              _selectedIndex == 1
                  ? 'assets/activity.png'
                  : 'assets/analytics.png',
              scale: 4,
            ),
            label: 'Analytics',
          ),
          const BottomNavigationBarItem(
            icon: CircleAvatar(
              backgroundColor: primaryColor,
              radius: 20,
              child: Icon(
                Icons.add,
                color: Colors.black,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              _selectedIndex == 3
                  ? 'assets/sidebar.png'
                  : 'assets/sidebar-simple.png',
              scale: 4,
            ),
            label: 'Subsciption',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              _selectedIndex == 4
                  ? 'assets/SettingS.png'
                  : 'assets/Setting.png',
              scale: 4,
            ),
            label: 'Settings',
          ),
        ],
      ),
      body: _selectedIndex == 3
          ? GetBuilder<NavController>(builder: (controller) {
              return subscriptionPages[controller.subscriptionIndex];
            })
          : _widgetOptions[_selectedIndex],
    );
  }
}

// ignore: must_be_immutable
class _BottomNavTablet extends StatefulWidget {
  _BottomNavTablet({Key? key, this.index = 0}) : super(key: key);
  int? index;
  @override
  State<_BottomNavTablet> createState() => __BottomNavTabletState();
}

class __BottomNavTabletState extends State<_BottomNavTablet> {
  int _currentIndex = 0;
  final List _screens = [
    const Home(),
    const Analytics(),
    const SizedBox(),
    const FreeTrialGetStarted(),
    SettingScreen(),
  ];

  void _updateIndex(int value) {
    final NavController _navController = Get.find();
    _navController.updateSubscriptionIndex(0);
    _navController.updateUserAnayticIndex(0);
    setState(() {
      _currentIndex = value;
    });
  }

  @override
  void initState() {
    super.initState();
    if (widget.index != null) {
      _currentIndex = widget.index!;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(children: [
        SizedBox(
          height: double.infinity,
          width: Get.width * 0.1,
          child: Stack(
            children: [
              Container(
                  height: double.infinity,
                  width: Get.width * 0.1,
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _CustomBtmNavItem(
                          label: 'Home',
                          isSelected: _currentIndex == 0,
                          iconPath: _currentIndex == 0
                              ? 'assets/Home.png'
                              : 'assets/Polygon 1.png',
                          onTap: () {
                            _updateIndex(0);
                          }),
                      _CustomBtmNavItem(
                          label: 'Analytics',
                          isSelected: _currentIndex == 1,
                          iconPath: _currentIndex == 1
                              ? 'assets/activity.png'
                              : 'assets/analytics.png',
                          onTap: () {
                            _updateIndex(1);
                          }),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 56),
                        child: GestureDetector(
                          onTap: () {
                            Get.to(
                              () => Myhome(
                                index: 2,
                                showBottomNavigatioBar: true,
                                postDataOfImage: null,
                                postDataOfVideo: null,
                                isVideo: false,
                              ),
                            );
                          },
                          child: const CircleAvatar(
                            backgroundColor: primaryColor,
                            radius: 20,
                            child: Icon(
                              Icons.add,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      _CustomBtmNavItem(
                          label: 'Subsription',
                          isSelected: _currentIndex == 3,
                          iconPath: _currentIndex == 3
                              ? 'assets/sidebar.png'
                              : 'assets/sidebar-simple.png',
                          onTap: () {
                            _updateIndex(3);
                          }),
                      _CustomBtmNavItem(
                          label: 'Settings',
                          isSelected: _currentIndex == 4,
                          iconPath: _currentIndex == 4
                              ? 'assets/SettingS.png'
                              : 'assets/Setting.png',
                          onTap: () {
                            _updateIndex(4);
                          }),
                      const SizedBox(
                        height: 54,
                      ),
                    ],
                  )),
              if (_currentIndex == 0)
                Padding(
                    padding: const EdgeInsets.only(top: 42),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: InkWell(
                        onTap: () {
                          Get.to(
                            () => Myhome(
                              index: 2,
                              showBottomNavigatioBar: true,
                              postDataOfImage: null,
                              postDataOfVideo: null,
                              isVideo: false,
                            ),
                          );
                        },
                        child: circularContainer(
                          image: 'assets/Edit Square.png',
                        ),
                      ),
                    )),
              GetBuilder<NavController>(builder: (_controller) {
                return _controller.userAnalyticsIndex == 0
                    ? const SizedBox()
                    : Padding(
                        padding: const EdgeInsets.only(top: 42),
                        child: Align(
                            alignment: Alignment.topCenter,
                            child: GestureDetector(
                              onTap: () {
                                _controller.updateUserAnayticIndex(0);
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 30),
                                padding: const EdgeInsets.all(8),
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(70),
                                  color: greyColor,
                                ),
                                child: const Icon(Icons.keyboard_arrow_left),
                              ),
                            )),
                      );
              }),
              GetBuilder<NavController>(builder: (_controller) {
                return _controller.subscriptionIndex == 0
                    ? const SizedBox()
                    : Padding(
                        padding: const EdgeInsets.only(top: 42),
                        child: Align(
                            alignment: Alignment.topCenter,
                            child: GestureDetector(
                              onTap: () {
                                _controller.updateSubscriptionIndex(0);
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 30),
                                padding: const EdgeInsets.all(8),
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(70),
                                  color: greyColor,
                                ),
                                child: const Icon(Icons.keyboard_arrow_left),
                              ),
                            )),
                      );
              }),
            ],
          ),
        ),
        Expanded(
          child: GetBuilder<NavController>(
            init: NavController(),
            builder: (value) {
              if (_currentIndex == 1) {
                return analyticPages[value.userAnalyticsIndex];
              } else if (_currentIndex == 3) {
                return subscriptionPages[value.subscriptionIndex];
              }
              return _screens[_currentIndex];
            },
          ),
        )
      ]),
    );
  }
}

class _CustomBtmNavItem extends StatelessWidget {
  const _CustomBtmNavItem({
    Key? key,
    required this.label,
    required this.iconPath,
    required this.onTap,
    required this.isSelected,
  }) : super(key: key);

  final String label, iconPath;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        width: 60,
        height: 60,
        padding: const EdgeInsets.only(top: 8),
        margin: const EdgeInsets.only(bottom: 28),
        child: Column(
          children: [
            Image.asset(iconPath, height: 24),
            if (isSelected)
              const SizedBox(
                height: 6,
              ),
            if (isSelected)
              Container(
                height: 6,
                width: 6,
                decoration: const BoxDecoration(
                  color: Color(0xFF497BC4),
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
