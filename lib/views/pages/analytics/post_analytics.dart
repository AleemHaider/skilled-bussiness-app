import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skilled_business/utils/app_colors.dart';
import 'package:skilled_business/views/widgets/all_widgets.dart';

import '../../../models/girde_view_model.dart';
import '../../responsive.dart';
import '../../widgets/chart.dart';

class PostAnalytics extends StatefulWidget {
  PostAnalytics({
    Key? key,
  }) : super(key: key);

  @override
  State<PostAnalytics> createState() => _PostAnalyticsState();
}

class _PostAnalyticsState extends State<PostAnalytics> {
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

  String dropdownvalue = 'This Week';
  var items = ['This Week', 'Today', 'This Month', 'This Year', 'All Time'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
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
            Text(
              'Post Analytics',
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
      ),
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: DefaultTabController(
                length: 5,
                child: Container(
                  width: Get.width,
                  color: BGcolor,
                  padding: EdgeInsets.only(
                    top: Get.height * 0.03,
                    left: 15,
                    right: 15,
                  ),
                  child: Column(
                    // shrinkWrap: true,
                    children: [
                      if (Responsive.isTablet(context))
                        SizedBox(
                          height: Get.height * 0.03,
                        ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: Get.width * 0.6,
                            child: Text(
                              'The top 10 new UI/UX design course .',
                              style: GoogleFonts.manrope(
                                fontSize: Get.height * 0.025,
                                fontWeight: FontWeight.w700,
                                color: textColor,
                              ),
                            ),
                          ),
                          Container(
                            height: Get.height * 0.05,
                            margin: EdgeInsets.only(right: 2),
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: greycolor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: DropdownButton(
                              iconEnabledColor: Color(0xff777B82),
                              borderRadius: BorderRadius.circular(4),
                              style: GoogleFonts.manrope(
                                fontSize: 13,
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
                                setState(
                                  () {
                                    dropdownvalue = newValue!;
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: Get.height * 0.03,
                      ),
                      TabBar(
                        isScrollable:
                            Responsive.isMobile(context) ? true : false,
                        unselectedLabelColor: unSelectedBottomColor,
                        labelColor: Color(0xff333943),
                        indicatorColor: indicatorColor,
                        tabs: [
                          Container(
                            child: Text('Views'),
                            margin: EdgeInsets.symmetric(
                              vertical: Get.height * 0.01,
                            ),
                          ),
                          Container(
                            child: Text('Like'),
                            margin: EdgeInsets.symmetric(
                              vertical: Get.height * 0.01,
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(
                              vertical: Get.height * 0.01,
                            ),
                            child: Text('Share'),
                          ),
                          Text('Website taps'),
                          Text('Profile taps')
                        ],
                      ),
                      Expanded(
                        // height: Get.height * 0.66,
                        // alignment: Alignment.topCenter,
                        child: Row(
                          children: [
                            Expanded(
                              child: TabBarView(
                                  physics: NeverScrollableScrollPhysics(),
                                  children: [
                                    for (var i = 0; i < 5; i++)
                                      SizedBox(
                                        height: Responsive.isMobile(context)
                                            ? Get.height * 0.66
                                            : Get.height * 0.5,
                                        width: Get.width,
                                        child: Column(
                                          children: [
                                            SizedBox(
                                              height: Get.height * 0.3,
                                              child: LineChartSample2(
                                                spots: selectedSpotList,
                                              ),
                                            ),
                                            SizedBox(
                                              height:
                                                  Responsive.isTablet(context)
                                                      ? 32
                                                      : 24,
                                            ),
                                            Row(
                                              children: [
                                                _PostAnalyticBox(data: data[0]),
                                                const SizedBox(width: 12),
                                                _PostAnalyticBox(data: data[1])
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 12,
                                            ),
                                            Row(
                                              children: [
                                                _PostAnalyticBox(data: data[2]),
                                                const SizedBox(width: 12),
                                                _PostAnalyticBox(data: data[3])
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 12,
                                            ),
                                            Row(
                                              children: [
                                                _PostAnalyticBox(data: data[4]),
                                                const SizedBox(width: 12),
                                                Expanded(child: SizedBox()),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                  ]),
                            ),
                          ],
                        ),
                      ),
                    ],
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

class _PostAnalyticBox extends StatelessWidget {
  const _PostAnalyticBox({
    Key? key,
    required this.data,
  }) : super(key: key);

  final GrideViewModel data;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 60,
        padding: EdgeInsets.symmetric(
          horizontal: 16,
          // vertical: Get.height * 0.01,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            width: 1,
            color: greyContainerColor,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.amount!,
                  style: GoogleFonts.manrope(
                    fontSize: Get.height * 0.023,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                Text(
                  data.etc!,
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w400,
                    fontSize: Get.height * 0.015,
                    color: unSelectedBottomColor,
                  ),
                ),
              ],
            ),
            Image.asset(
              data.image!,
              height: Get.height * 0.03,
              width: 20,
            ),
          ],
        ),
      ),
    );
  }
}
