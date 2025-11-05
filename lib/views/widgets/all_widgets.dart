import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/girde_view_model.dart';
import '../../utils/app_colors.dart';
import '../../views/responsive.dart';
import 'chart.dart';
import 'custom_widgets.dart';

tabAppBar({title, trailing}) {
  return PreferredSize(
    preferredSize: const Size.fromHeight(100),
    child: Builder(builder: (context) {
      return Row(
        children: [
          const SizedBox(
            width: 16,
          ),
          SizedBox(child: customBackButton()),
          title != null ? const Spacer() : const SizedBox(),
          title != null
              ? Container(
                  margin: EdgeInsets.only(top: Get.height * 0.01),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.manrope(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              : SizedBox(
                  width: Responsive.isTablet(context) ? 120 : 12,
                ),
          const Spacer(),
          if (trailing != null) trailing,
        ],
      );
    }),
  );
}

Widget backButton({String? imageUrl}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 30),
    padding: const EdgeInsets.all(12),
    width: 40,
    height: 40,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(70),
      color: greyColor,
    ),
    child: Image.asset(
      imageUrl!,
    ),
  );
}

List<GrideViewModel> data = [
  GrideViewModel(
    amount: '50,760',
    etc: 'View post',
    image: 'assets/Eye-open.png',
  ),
  GrideViewModel(
    amount: '10,760',
    etc: 'Like',
    image: 'assets/greyHeart.png',
  ),
  GrideViewModel(
    amount: '10,760',
    etc: 'Share',
    image: 'assets/greyshare-2.png',
  ),
  GrideViewModel(
    amount: '10,760',
    etc: 'Profile taps',
    image: 'assets/Group 38195.png',
  ),
  GrideViewModel(
    amount: '50,760',
    etc: 'Website taps',
    image: 'assets/Group 38194.png',
  )
];

Widget postAnalytics(BuildContext context) {
  return ListView(
    // physics: NeverScrollableScrollPhysics(),
    children: [
      LineChartSample2(),
      SizedBox(
        height: Responsive.isTablet(context) ? 32 : Get.height * 0.02,
      ),
      GridView.builder(
        itemCount: data.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: Responsive.isTablet(context) ? 5 : 2,
          childAspectRatio: 2.1,
          crossAxisSpacing: 16,
          mainAxisSpacing: Get.height * 0.01,
        ),
        itemBuilder: (context, i) {
          return Container(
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
                      data[i].amount!,
                      style: GoogleFonts.manrope(
                        fontSize: Get.height * 0.023,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    Text(
                      data[i].etc!,
                      style: GoogleFonts.manrope(
                        fontWeight: FontWeight.w400,
                        fontSize: Get.height * 0.015,
                        color: unSelectedBottomColor,
                      ),
                    ),
                  ],
                ),
                Image.asset(
                  data[i].image!,
                  height: Get.height * 0.03,
                  width: 20,
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}
