import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/utils/app_Colors.dart';
import 'package:skilled_business/views/pages/analytics/post_analytics.dart';
import 'package:skilled_business/views/pages/promotion/targeted_promotion.dart';
import 'package:skilled_business/views/widgets/alll_widgets.dart';
import 'package:skilled_business/views/widgets/bar_chart.dart';

import '../../responsive.dart';

class UserAnalytics extends StatefulWidget {
  const UserAnalytics({Key? key}) : super(key: key);

  @override
  State<UserAnalytics> createState() => _UserAnalyticsState();
}

class _UserAnalyticsState extends State<UserAnalytics> {
  String dropdownvalue = 'Views';
  var items = ['Views', 'Likes', 'Clicks', 'Conversions'];
  String dropdownval = 'Recent';
  var items1 = ['Recent', 'Oldest', 'Most Views', 'Least Views'];

  bool isShow = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Responsive.isTablet(context)
            ? null
            : Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    Get.back();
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
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'User Analytics',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: textColor,
              ),
            ),
            if (Responsive.isTablet(context))
              SizedBox(
                width: Get.width * 0.08,
              ),
          ],
        ),
        elevation: 0.0,
      ),
      body: SafeArea(
        child: DefaultTabController(
          length: 4,
          child: Container(
            width: Get.width,
            color: BGcolor,
            padding: EdgeInsets.symmetric(
                horizontal:
                    Responsive.isTablet(context) ? Get.width * 0.025 : 16,
                vertical: 25),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (Responsive.isTablet(context))
                        const SizedBox(
                          height: 23,
                        ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'All Posts',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: textColor,
                            ),
                          ),
                          Container(
                            height: 40,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: greycolor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: DropdownButton(
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff777B82),
                              ),
                              underline: Container(),
                              // Initial Value
                              value: dropdownvalue,

                              // Down Arrow Icon
                              icon: const Icon(
                                Icons.keyboard_arrow_down,
                                color: Color(0xff777B82),
                                size: 20,
                              ),

                              // Array list of items
                              items: items.map((String items) {
                                return DropdownMenuItem(
                                  value: items,
                                  child: Text(
                                    items,
                                  ),
                                );
                              }).toList(),
                              // After selecting the desired option,it will
                              // change button value to selected value
                              onChanged: (String? newValue) {
                                setState(() {
                                  dropdownvalue = newValue!;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TabBar(
                        indicatorColor: indicatorColor,
                        labelColor: Color(0xff333943),
                        isScrollable:
                            Responsive.isMobile(context) ? true : false,
                        tabs: [
                          Text('Interests\n'),
                          Text('Gender\n'),
                          Text('Age\n'),
                          Text('Top Territories\n'),
                        ],
                      ),
                      Expanded(
                        child: TabBarView(
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            ListView(
                              shrinkWrap: true,
                              children: [
                                SizedBox(
                                  height: Responsive.isTablet(context)
                                      ? Get.height * 0.6
                                      : Get.height * 0.4,
                                  width: double.infinity,
                                  child: BarChart(),
                                ),
                                const SizedBox(
                                  height: 30,
                                ),
                                InkWell(
                                  onTap: () {
                                    if (isShow) {
                                      Get.to(
                                        () => Targeted_Promotion(),
                                      );
                                      return;
                                    }
                                    isShow = true;
                                    setState(() {});
                                  },
                                  child: analyticsAndPosts(
                                    title1: 'Select Who Sees Your Content',
                                    title: 'Targeted Promotion',
                                  ),
                                ),
                                isShow == false
                                    ? Column(
                                        children: [
                                          SizedBox(
                                            height: Get.height * 0.1,
                                          ),
                                          Column(
                                            children: [
                                              const Text(
                                                'No Promotions Data Yet',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: textColor,
                                                ),
                                              ),
                                              const Text(
                                                'Click above to start running targetted promotions',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: unSelectedBottomColor,
                                                ),
                                              ),
                                              Image.asset(
                                                'assets/Empty Inbox _Flatline (3) 1.png',
                                                width: Get.width * 0.6,
                                              )
                                            ],
                                          ),
                                        ],
                                      )
                                    : Column(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                                bottom: 10, top: 15),
                                            height: 60,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: const [
                                                    Text(
                                                      'Promotions Data',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    Text(
                                                      'Select Post to View Data',
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color:
                                                            unSelectedBottomColor,
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                Container(
                                                  height: 40,
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      horizontal: 10),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                    color: girdeViewBorder,
                                                  ),
                                                  child: DropdownButton(
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Color(0xff777B82),
                                                    ),
                                                    underline: Container(),
                                                    // Initial Value
                                                    value: dropdownval,
                                                    // Down Arrow Icon
                                                    icon: const Icon(
                                                      Icons.keyboard_arrow_down,
                                                      color: Color(0xff777B82),
                                                      size: 20,
                                                    ),
                                                    // Array list of items
                                                    items: items1
                                                        .map((String items) {
                                                      return DropdownMenuItem(
                                                        value: items,
                                                        child: Text(
                                                          items,
                                                        ),
                                                      );
                                                    }).toList(),
                                                    // After selecting the desired option,it will
                                                    // change button value to selected value
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        dropdownval = newValue!;
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              Get.to(() => PostAnalytics());
                                            },
                                            child: analyticsAndPosts(
                                              title1: '09/05',
                                              title:
                                                  'C++ Programming for Beginners',
                                            ),
                                          )
                                        ],
                                      )
                              ],
                            ),
                            ListView(
                              shrinkWrap: true,
                              children: [
                                const SizedBox(
                                  height: 30,
                                ),
                                SizedBox(
                                    height: 500,
                                    width: double.infinity,
                                    child: BarChart()),
                                const SizedBox(
                                  height: 30,
                                ),
                                InkWell(
                                  onTap: () {
                                    if (isShow) {
                                      Get.to(() => Targeted_Promotion());
                                      return;
                                    }
                                    isShow = true;
                                    setState(() {});
                                  },
                                  child: analyticsAndPosts(
                                    title1: 'Select Who Sees Your Content',
                                    title: 'Targeted Promotion',
                                  ),
                                ),
                                isShow == false
                                    ? Column(
                                        children: [
                                          SizedBox(
                                            height: Get.height * 0.1,
                                          ),
                                          Column(
                                            children: [
                                              const Text(
                                                'No Promotions Data Yet',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: textColor,
                                                ),
                                              ),
                                              const Text(
                                                'Click above to start running targetted promotions',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: unSelectedBottomColor,
                                                ),
                                              ),
                                              Image.asset(
                                                'assets/Empty Inbox _Flatline (3) 1.png',
                                                width: Get.width * 0.6,
                                              )
                                            ],
                                          ),
                                        ],
                                      )
                                    : Column(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                                bottom: 10, top: 15),
                                            height: 60,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: const [
                                                    Text(
                                                      'Promotions Data',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    Text(
                                                      'Select Post to View Data',
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color:
                                                            unSelectedBottomColor,
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                Container(
                                                  height: 40,
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 15, right: 15),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                    color: girdeViewBorder,
                                                  ),
                                                  child: DropdownButton(
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Color(0xff777B82),
                                                    ),
                                                    underline: Container(),
                                                    // Initial Value
                                                    value: dropdownval,
                                                    // Down Arrow Icon
                                                    icon: const Icon(
                                                      Icons.keyboard_arrow_down,
                                                      color: Color(0xff777B82),
                                                      size: 20,
                                                    ),
                                                    // Array list of items
                                                    items: items1
                                                        .map((String items) {
                                                      return DropdownMenuItem(
                                                        value: items,
                                                        child: Text(
                                                          items,
                                                        ),
                                                      );
                                                    }).toList(),
                                                    // After selecting the desired option,it will
                                                    // change button value to selected value
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        dropdownval = newValue!;
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          analyticsAndPosts(
                                            title1: '09/05',
                                            title:
                                                'C++ Programming for Beginners',
                                          )
                                        ],
                                      )
                              ],
                            ),
                            ListView(
                              shrinkWrap: true,
                              children: [
                                const SizedBox(
                                  height: 30,
                                ),
                                SizedBox(
                                    height: 500,
                                    width: double.infinity,
                                    child: BarChart()),
                                const SizedBox(
                                  height: 30,
                                ),
                                InkWell(
                                  onTap: () {
                                    if (isShow) {
                                      Get.to(() => Targeted_Promotion());
                                      return;
                                    }
                                    isShow = true;
                                    setState(() {});
                                  },
                                  child: analyticsAndPosts(
                                    title1: 'Select Who Sees Your Content',
                                    title: 'Targeted Promotion',
                                  ),
                                ),
                                isShow == false
                                    ? Column(
                                        children: [
                                          SizedBox(
                                            height: Get.height * 0.1,
                                          ),
                                          Column(
                                            children: [
                                              const Text(
                                                'No Promotions Data Yet',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: textColor,
                                                ),
                                              ),
                                              const Text(
                                                'Click above to start running targetted promotions',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: unSelectedBottomColor,
                                                ),
                                              ),
                                              Image.asset(
                                                'assets/Empty Inbox _Flatline (3) 1.png',
                                                width: Get.width * 0.6,
                                              )
                                            ],
                                          ),
                                        ],
                                      )
                                    : Column(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                                bottom: 10, top: 15),
                                            height: 60,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: const [
                                                    Text(
                                                      'Promotions Data',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    Text(
                                                      'Select Post to View Data',
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color:
                                                            unSelectedBottomColor,
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                Container(
                                                  height: 40,
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 15, right: 15),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                    color: girdeViewBorder,
                                                  ),
                                                  child: DropdownButton(
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Color(0xff777B82),
                                                    ),
                                                    underline: Container(),
                                                    // Initial Value
                                                    value: dropdownval,
                                                    // Down Arrow Icon
                                                    icon: const Icon(
                                                      Icons.keyboard_arrow_down,
                                                      color: Color(0xff777B82),
                                                      size: 20,
                                                    ),
                                                    // Array list of items
                                                    items: items1
                                                        .map((String items) {
                                                      return DropdownMenuItem(
                                                        value: items,
                                                        child: Text(
                                                          items,
                                                        ),
                                                      );
                                                    }).toList(),
                                                    // After selecting the desired option,it will
                                                    // change button value to selected value
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        dropdownval = newValue!;
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          analyticsAndPosts(
                                            title1: '09/05',
                                            title:
                                                'C++ Programming for Beginners',
                                          )
                                        ],
                                      )
                              ],
                            ),
                            ListView(
                              shrinkWrap: true,
                              children: [
                                const SizedBox(
                                  height: 30,
                                ),
                                SizedBox(
                                    height: 500,
                                    width: double.infinity,
                                    child: BarChart()),
                                const SizedBox(
                                  height: 30,
                                ),
                                InkWell(
                                  onTap: () {
                                    if (isShow) {
                                      Get.to(() => Targeted_Promotion());
                                      return;
                                    }
                                    isShow = true;
                                    setState(() {});
                                  },
                                  child: analyticsAndPosts(
                                    title1: 'Select Who Sees Your Content',
                                    title: 'Targeted Promotion',
                                  ),
                                ),
                                isShow == false
                                    ? Column(
                                        children: [
                                          SizedBox(
                                            height: Get.height * 0.1,
                                          ),
                                          Column(
                                            children: [
                                              const Text(
                                                'No Promotions Data Yet',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: textColor,
                                                ),
                                              ),
                                              const Text(
                                                'Click above to start running targetted promotions',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: unSelectedBottomColor,
                                                ),
                                              ),
                                              Image.asset(
                                                'assets/Empty Inbox _Flatline (3) 1.png',
                                                width: 220,
                                              )
                                            ],
                                          ),
                                        ],
                                      )
                                    : Column(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                                bottom: 10, top: 15),
                                            height: 60,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: const [
                                                    Text(
                                                      'Promotions Data',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    Text(
                                                      'Select Post to View Data',
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color:
                                                            unSelectedBottomColor,
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                Container(
                                                  height: 40,
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 15, right: 15),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                    color: girdeViewBorder,
                                                  ),
                                                  child: DropdownButton(
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Color(0xff777B82),
                                                    ),
                                                    underline: Container(),
                                                    // Initial Value
                                                    value: dropdownval,
                                                    // Down Arrow Icon
                                                    icon: const Icon(
                                                      Icons.keyboard_arrow_down,
                                                      color: Color(0xff777B82),
                                                      size: 20,
                                                    ),
                                                    // Array list of items
                                                    items: items1
                                                        .map((String items) {
                                                      return DropdownMenuItem(
                                                        value: items,
                                                        child: Text(
                                                          items,
                                                        ),
                                                      );
                                                    }).toList(),
                                                    // After selecting the desired option,it will
                                                    // change button value to selected value
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        dropdownval = newValue!;
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          analyticsAndPosts(
                                            title1: '09/05',
                                            title:
                                                'C++ Programming for Beginners',
                                          )
                                        ],
                                      )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (Responsive.isTablet(context))
                  SizedBox(width: Get.width * 0.15)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
