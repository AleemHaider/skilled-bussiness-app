import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skilled_business/views/pages/creat_post/createpost.dart';
import 'package:skilled_business/views/pages/creat_post/widget.dart';

import '../../../models/feed_page_model.dart';
import '../../../utils/app_colors.dart';
import '../../responsive.dart';
import '../bottom_navigation/bottom_navigation.dart';
import '../bottom_navigation/home.dart';
import '../promotion/targeted_promotion.dart';
import '../setting/settingPage.dart';
import '../subscription/freeTrial/freetrial_getstarted.dart';
import 'createvideo.dart';

class Myhome extends StatefulWidget {
  Myhome({
    this.index,
    this.showBottomNavigatioBar,
    this.postDataOfImage,
    this.postDataOfVideo,
    this.isVideo,
  });
  int? index;
  bool? showBottomNavigatioBar;
  FeedModel? postDataOfImage;
  FeedModel? postDataOfVideo;
  bool? isVideo;
  @override
  _MyhomeState createState() => _MyhomeState();
}

class _MyhomeState extends State<Myhome> with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  final List<Widget> _widgetOptions = <Widget>[
    const Home(),
    Targeted_Promotion(),
    Myhome(),
    const FreeTrialGetStarted(),
    SettingScreen(),
  ];

  void _onItemTapped(int index) {
    Get.offAll(() => BottomNavigation(
          index: index,
        ));
    return;
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    _selectedIndex = widget.index!;
    if (widget.isVideo == true) {
      tabController!.animateTo(1);
    }
    setState(() {});
  }

  TabController? tabController;

  @override
  Widget build(BuildContext context) {
    var screenheight = MediaQuery.of(context).size.height;
    var screenwidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Row(
          children: [
            if (Responsive.isTablet(context))
              SizedBox(
                width: Get.width * 0.12,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Align(
                      alignment: Alignment.topCenter,
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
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
                          child: Icon(Icons.keyboard_arrow_left),
                        ),
                      )),
                ),
              ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                    right: Responsive.isTablet(context) ? Get.width * 0.04 : 0),
                child: Column(
                  //  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: screenheight * 0.02),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          myText(
                            text: "Create Post or Video",
                            style: GoogleFonts.manrope(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: Responsive.isTablet(context)
                          ? 32
                          : screenheight * 0.02,
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      child: TabBar(
                        indicatorSize: TabBarIndicatorSize.label,
                        controller: tabController,
                        onTap: (index) {},
                        unselectedLabelColor: Colors.grey[100],
                        labelColor: Colors.white,
                        indicatorColor: Colors.black,
                        labelPadding: const EdgeInsets.only(left: 32),
                        // unselectedLabelColor: Colors.grey,
                        tabs: [
                          Tab(
                            child: Row(
                              children: [
                                Image(
                                  image: AssetImage('assets/img.png'),
                                  width: 20,
                                  height: 20,
                                ),
                                SizedBox(
                                  width: 9,
                                ),
                                myText(
                                    text: "Create post",
                                    style: GoogleFonts.manrope(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black))
                              ],
                            ),
                          ),
                          Tab(
                            child: Row(
                              children: [
                                Image(
                                  image: AssetImage('assets/img_1.png'),
                                  width: 20,
                                  height: 20,
                                ),
                                SizedBox(
                                  width: 9,
                                ),
                                myText(
                                    text: "Create Video",
                                    style: GoogleFonts.manrope(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black))
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        color: Colors.white,
                        width: double.infinity,
                        child: TabBarView(
                          physics: const NeverScrollableScrollPhysics(),
                          controller: tabController,
                          children: [
                            CreatePost(feedDate: widget.postDataOfImage),
                            CreateVideo(
                              feedDate: widget.postDataOfImage,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
