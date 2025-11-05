import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/controllers/navigation_controller.dart';
import 'package:skilled_business/utils/app_colors.dart';
import 'package:skilled_business/views/responsive.dart';
import 'package:skilled_business/views/widgets/alll_widgets.dart';
import 'package:skilled_business/views/widgets/chart.dart';

import 'post_analytics.dart';
import 'user_analytics.dart';

class Analytics extends StatefulWidget {
  const Analytics({Key? key}) : super(key: key);

  @override
  _AnalyticsState createState() => _AnalyticsState();
}

class _AnalyticsState extends State<Analytics> {
  String dropdownvalue = 'This Week';
  // List of items in our dropdown menu
  List<FlSpot> sp0 = const [
    FlSpot(0, 1),
    FlSpot(1, 1),
    FlSpot(2, 2),
    FlSpot(3.5, 2),
    FlSpot(4.5, 3),
    FlSpot(5.5, 3),
    FlSpot(6, 2),
    FlSpot(6.2, 2),
    FlSpot(7, 4),
    FlSpot(7.3, 4),
    FlSpot(8, 3),
    FlSpot(9, 3),
    FlSpot(9.5, 1.5),
    FlSpot(10, 2.5),
    FlSpot(13, 2.5),
  ];
  List<FlSpot> sp1 = const [
    FlSpot(0, 1),
    FlSpot(1, 3),
    FlSpot(2, 2),
    FlSpot(3.5, 2),
    FlSpot(4.5, 2),
    FlSpot(5.5, 3),
    FlSpot(6, 1),
    FlSpot(6.2, 2),
    FlSpot(7, 4),
    FlSpot(7.3, 3),
    FlSpot(8, 4),
    FlSpot(9, 3),
    FlSpot(9.5, 1.5),
    FlSpot(10, 2.3),
    FlSpot(13, 2.5),
  ];
  List<FlSpot> sp2 = const [
    FlSpot(0, 1),
    FlSpot(1, 1),
    FlSpot(2, 1),
    FlSpot(3.5, 2),
    FlSpot(4.5, 4),
    FlSpot(5.5, 3),
    FlSpot(6, 2),
    FlSpot(6.2, 5),
    FlSpot(7, 4),
    FlSpot(7.3, 4),
    FlSpot(8, 3),
    FlSpot(9, 4),
    FlSpot(9.5, 1.5),
    FlSpot(10, 2.5),
    FlSpot(13, 3.5),
  ];
  List<FlSpot> sp3 = const [
    FlSpot(0, 1),
    FlSpot(1, 1),
    FlSpot(2, 2),
    FlSpot(3.5, 4),
    FlSpot(4.5, 3),
    FlSpot(5.5, 3),
    FlSpot(6, 2),
    FlSpot(6.2, 2),
    FlSpot(7, 4),
    FlSpot(7.3, 4),
    FlSpot(8, 3),
    FlSpot(9, 3),
    FlSpot(9.5, 1.5),
    FlSpot(10, 3.5),
    FlSpot(13, 2.5),
  ];
  List<FlSpot> spo4 = const [
    FlSpot(0, 1),
    FlSpot(1, 3),
    FlSpot(2, 2),
    FlSpot(3.5, 4),
    FlSpot(4.5, 3),
    FlSpot(5.5, 3),
    FlSpot(6, 2),
    FlSpot(6.2, 3),
    FlSpot(7, 4),
    FlSpot(7.3, 2),
    FlSpot(8, 3),
    FlSpot(9, 3),
    FlSpot(9.5, 1.5),
    FlSpot(10, 1.5),
    FlSpot(13, 3.5),
  ];

  var items = [
    'This Week',
    'Today',
    'This Month',
    'This Year',
    'All Time',
  ];

  List<FlSpot> selectedSpotList = [];

  getSpotList() {
    switch (dropdownvalue) {
      case 'This Week':
        selectedSpotList = sp0;
        break;
      case 'Today':
        selectedSpotList = sp1;
        break;
      case 'This Month':
        selectedSpotList = sp2;
        break;
      case 'This Year':
        selectedSpotList = sp3;
        break;
      case 'All Time':
        selectedSpotList = spo4;
        break;
    }

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getSpotList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Business Analytics',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: textColor,
              ),
            ),
            if (Responsive.isTablet(context))
              SizedBox(
                width: Get.width * 0.08,
              ),
          ],
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: DefaultTabController(
                length: 4,
                child: SingleChildScrollView(
                  child: Container(
                    color: BGcolor,
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                        horizontal: Responsive.isTablet(context)
                            ? Get.width * 0.025
                            : 16,
                        vertical: 25),
                    child: Column(
                      children: [
                        SizedBox(
                          height: Get.height * 0.04,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'User activity',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: textColor,
                              ),
                            ),
                            Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: greycolor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: DropdownButton(
                                iconEnabledColor: const Color(0xff777B82),
                                borderRadius: BorderRadius.circular(4),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff777B82),
                                ),
                                underline: Container(),
                                // Initial Value
                                value: dropdownvalue,

                                // Down Arrow Icon
                                icon: const Icon(Icons.keyboard_arrow_down),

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
                                  setState(
                                    () {
                                      dropdownvalue = newValue!;
                                      getSpotList();
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 17,
                        ),
                        TabBar(
                          isScrollable:
                              Responsive.isTablet(context) ? false : true,
                          labelColor: Color(0xff333943),
                          indicatorSize: TabBarIndicatorSize.label,
                          unselectedLabelColor: unSelectedBottomColor,
                          unselectedLabelStyle: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w400),
                          labelStyle: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w400),
                          indicatorColor: indicatorColor,
                          tabs: [
                            Text('Views\n'),
                            Text('Conversion rate\n'),
                            Text('Website taps\n'),
                            Text('Profile taps\n'),
                          ],
                        ),
                        SizedBox(
                          width: Get.width,
                          height: Responsive.isTablet(context)
                              ? Get.width * 0.3
                              : 230,
                          // color: Colorss.amber,
                          child: TabBarView(
                            // physics: NeverScrollableScrollPhysics(),
                            children: [
                              /////THIS IS FIRST TAB BAR DATA ==-> VIEWS <-=== //////////////

                              LineChartSample2(
                                spots: selectedSpotList,
                              ),
                              LineChartSample2(
                                spots: selectedSpotList,
                              ),
                              LineChartSample2(
                                spots: selectedSpotList,
                              ),
                              LineChartSample2(
                                spots: selectedSpotList,
                              ),

                              /////THIS IS FIRST TAB BAR DATA ==-> VIEWS <-=== //////////////
                              ///
                              ////////
                              // Column(
                              //   children: [
                              //     Container(
                              //       height: 200,
                              //       // child: BarChart(),
                              //       child: LineChartSample2(),
                              //     ),
                              //     SizedBox(
                              //       height: 20,
                              //     ),
                              //     InkWell(
                              //       onTap: () {
                              //         Get.to(() => UserAnalytics());
                              //       },
                              //       child: analyticsAndPosts(
                              //           title: 'User Analytics',
                              //           title1: 'See more detailed data'),
                              //     ),
                              //     Container(
                              //       alignment: Alignment.topLeft,
                              //       child: Text(
                              //         'Posts',
                              //         style: TextStyle(
                              //           fontSize: 16,
                              //           fontWeight: FontWeight.w700,
                              //           color: textColor,
                              //         ),
                              //       ),
                              //     ),
                              //     SizedBox(
                              //       height: 15,
                              //     ),
                              //     InkWell(
                              //       onTap: () {
                              //         Get.to(() => PostAnalytics());
                              //       },
                              //       child: analyticsAndPosts(
                              //           title: 'The top 10 new UI/UX design course .',
                              //           title1: 'Monday at 2.00 AM'),
                              //     ),
                              //     analyticsAndPosts(
                              //         title: 'The top 10 new UI/UX design course .',
                              //         title1: 'Monday at 2.00 AM'),
                              //     SizedBox(
                              //       height: 15,
                              //     )
                              //   ],
                              // ),
                              /////
                              // Column(
                              //   children: [
                              //     Container(
                              //       height: 200,
                              //       // child: BarChart(),
                              //       child: LineChartSample2(),
                              //     ),
                              //     SizedBox(
                              //       height: 20,
                              //     ),
                              //     InkWell(
                              //       onTap: () {
                              //         Get.to(() => UserAnalytics());
                              //       },
                              //       child: analyticsAndPosts(
                              //           title: 'User Analytics',
                              //           title1: 'See more detailed data'),
                              //     ),
                              //     Container(
                              //       alignment: Alignment.topLeft,
                              //       child: Text(
                              //         'Posts',
                              //         style: TextStyle(
                              //           fontSize: 16,
                              //           fontWeight: FontWeight.w700,
                              //           color: textColor,
                              //         ),
                              //       ),
                              //     ),
                              //     SizedBox(
                              //       height: 15,
                              //     ),
                              //     InkWell(
                              //       onTap: () {
                              //         Get.to(() => PostAnalytics());
                              //       },
                              //       child: analyticsAndPosts(
                              //           title: 'The top 10 new UI/UX design course .',
                              //           title1: 'Monday at 2.00 AM'),
                              //     ),
                              //     analyticsAndPosts(
                              //         title: 'The top 10 new UI/UX design course .',
                              //         title1: 'Monday at 2.00 AM'),
                              //     SizedBox(
                              //       height: 15,
                              //     )
                              //   ],
                              // ),
                              /////////////
                              // Column(
                              //   children: [
                              //     Container(
                              //       height: 200,
                              //       // child: BarChart(),
                              //       child: LineChartSample2(),
                              //     ),
                              //     SizedBox(
                              //       height: 20,
                              //     ),
                              //     InkWell(
                              //       onTap: () {
                              //         Get.to(() => UserAnalytics());
                              //       },
                              //       child: analyticsAndPosts(
                              //           title: 'User Analytics',
                              //           title1: 'See more detailed data'),
                              //     ),
                              //     Container(
                              //       alignment: Alignment.topLeft,
                              //       child: Text(
                              //         'Posts',
                              //         style: TextStyle(
                              //           fontSize: 16,
                              //           fontWeight: FontWeight.w700,
                              //           color: textColor,
                              //         ),
                              //       ),
                              //     ),
                              //     SizedBox(
                              //       height: 15,
                              //     ),
                              //     InkWell(
                              //       onTap: () {
                              //         Get.to(() => PostAnalytics());
                              //       },
                              //       child: analyticsAndPosts(
                              //           title: 'The top 10 new UI/UX design course .',
                              //           title1: 'Monday at 2.00 AM'),
                              //     ),
                              //     analyticsAndPosts(
                              //         title: 'The top 10 new UI/UX design course .',
                              //         title1: 'Monday at 2.00 AM'),
                              //     SizedBox(
                              //       height: 15,
                              //     )
                              //   ],
                              // ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            const SizedBox(
                              height: 20,
                            ),
                            InkWell(
                              onTap: () {
                                if (Responsive.isTablet(context)) {
                                  final NavController _controller = Get.find();
                                  _controller.updateUserAnayticIndex(1);
                                } else {
                                  Get.to(() => UserAnalytics());
                                }
                              },
                              child: analyticsAndPosts(
                                  title: 'User Analytics',
                                  title1: 'See more detailed data'),
                            ),
                            Container(
                              alignment: Alignment.topLeft,
                              child: const Text(
                                'Posts',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: textColor,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            InkWell(
                              onTap: () {
                                if (Responsive.isTablet(context)) {
                                  final NavController _controller = Get.find();
                                  _controller.updateUserAnayticIndex(2);
                                } else {
                                  Get.to(() => PostAnalytics());
                                }

                                // Get.to(
                                //   () => PostAnalytics(
                                //     index: 1,
                                //     title:
                                //         'The top 10 new UI/\nUX design course .',
                                //   ),
                                // );
                              },
                              child: analyticsAndPosts(
                                title: 'The top 10 new UI/UX design course .',
                                title1: 'Monday at 2.00 AM',
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                if (Responsive.isTablet(context)) {
                                  final NavController _controller = Get.find();
                                  _controller.updateUserAnayticIndex(2);
                                } else {
                                  Get.to(() => PostAnalytics());
                                }
                              },
                              child: analyticsAndPosts(
                                  title: 'The top 10 new UI/UX design course .',
                                  title1: 'Monday at 2.00 AM'),
                            ),
                            const SizedBox(
                              height: 15,
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (Responsive.isTablet(context)) SizedBox(width: Get.width * 0.15)
          ],
        ),
      ),
    );
  }
}

// List<FlSpot> _monthlySpots = [
//   FlSpot(0, 0.0),
//   FlSpot(1, 60.0),
//   FlSpot(2, 130.0),
//   FlSpot(3, 100.0),
//   FlSpot(4, 130.0),
//   FlSpot(5, 160.0),
//   FlSpot(6, 190.0),
//   // FlSpot(7, 150.0),
//   // FlSpot(8, 170.0),
//   // FlSpot(9, 180.0),
//   // FlSpot(10, 140.0),
//   // FlSpot(11, 150.0),
// ];
// LineChartData mainData() {
//   return LineChartData(
//     rangeAnnotations: RangeAnnotations(verticalRangeAnnotations: []),
//     borderData: FlBorderData(
//       show: false, // to remove border around chart
//     ),
//     gridData: FlGridData(
//         drawHorizontalLine: true,
//         show: true, // to remove grids

//         // horizontalInterval: 10,
//         drawVerticalLine: false // or just remove vertical lines
//         ),
//     titlesData: FlTitlesData(
//       show: true, // for hide charts titles
//       rightTitles: SideTitles(showTitles: false), // for hide right side titles
//       topTitles: SideTitles(showTitles: false),
//       bottomTitles: SideTitles(
//         // customize bottom titles
//         showTitles: true,
//         reservedSize: 22,
//         interval: 1,
//         getTextStyles: (context, value) => const TextStyle(
//             color: Color(0xff68737d), fontWeight: FontWeight.bold, fontSize: 8),
//         getTitles: (value) {
//           switch (value.toInt()) {
//             case 1:
//               return 'Sat';
//             case 2:
//               return 'Sun';
//             case 3:
//               return 'Mon';
//             case 4:
//               return 'Tue';
//             case 5:
//               return 'Wed';
//             case 6:
//               return 'Thu';
//             case 7:
//               return 'Fri';
//           }
//           return '';
//         },
//         margin: 10,
//       ),
//       leftTitles: SideTitles(
//         // customize left titles
//         showTitles: true,
//         interval: 1,
//         getTextStyles: (context, value) => const TextStyle(
//           color: Color(0xff67727d),
//           fontWeight: FontWeight.bold,
//           fontSize: 12,
//         ),
//         getTitles: (value) {
//           switch (value.toInt()) {
//             case 1:
//               return '10k';
//             case 3:
//               return '30k';
//             case 5:
//               return '50k';
//           }
//           return '';
//         },
//       ),
//     ),
//     minX: 0,
//     maxX: _monthlySpots.length.toDouble(),
//     minY: 0,
//     maxY: 200,
//     lineTouchData: LineTouchData(
//       getTouchedSpotIndicator:
//           (LineChartBarData barData, List<int> spotIndexes) {
//         return spotIndexes.map((index) {
//           return TouchedSpotIndicatorData(
//             FlLine(
//               color: Colors.white.withOpacity(0.1),
//               strokeWidth: 2,
//               dashArray: [6, 3],
//             ),
//             FlDotData(
//               show: false,
//               getDotPainter: (spot, percent, barData, index) =>
//                   FlDotCirclePainter(
//                 radius: 8,
//                 color: [
//                   Colors.black,
//                   Colors.black,
//                 ][index],
//                 strokeWidth: 2,
//                 strokeColor: Colors.black,
//               ),
//             ),
//           );
//         }).toList();
//       },
//       enabled: true,
//       touchTooltipData: LineTouchTooltipData(
//         // customize tooltip
//         tooltipPadding: const EdgeInsets.all(8),
//         tooltipBgColor: Color(0xff2e3747).withOpacity(0.8),
//         getTooltipItems: (touchedSpots) {
//           return touchedSpots.map((touchedSpot) {
//             return LineTooltipItem(
//               '\$${touchedSpot.y.round()}.00',
//               const TextStyle(color: Colors.white, fontSize: 12.0),
//             );
//           }).toList();
//         },
//       ),
//       handleBuiltInTouches: true,
//     ),
//     lineBarsData: [
//       LineChartBarData(
//         // draw line chart
//         spots: _monthlySpots,
//         isCurved: true,
//         colors: [Color(0xff4890E0)],
//         barWidth: 2,
//         dotData: FlDotData(
//           show: false,
//         ),
//         belowBarData: BarAreaData(
//             show: true,
//             gradientFrom: Offset(0, 0),
//             gradientTo: Offset(0, 1),
//             colors: [
//               Colors.black.withOpacity(0.1),
//               Colors.black.withOpacity(0),
//             ]),
//       )
//     ],
//   );
// }

// class _Infections {
//   _Infections(this.year, this.victims);
//   final String year;
//   final double victims;
// }
