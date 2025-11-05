import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:skilled_business/models/feed_page_model.dart';
import 'package:skilled_business/utils/app_colors.dart';
import 'package:skilled_business/views/pages/creat_post/myhome.dart';
import 'package:skilled_business/views/responsive.dart';
import 'package:skilled_business/views/widgets/alll_widgets.dart';

import '../setting/notifications.dart';
import '../setting/tabbardata.dart';
import 'bottom_navigation.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String dropdownvalue = 'Recent';

  // List of items in our dropdown menu
  var items = [
    'Recent',
    'Oldest',
    'Relevance',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.only(
              top: 10,
            ),
            color: BGcolor,
            width: Get.width,
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (Responsive.isMobile(context))
                        InkWell(
                          onTap: () {
                            Get.offAll(
                              () => BottomNavigation(
                                index: 2,
                              ),
                            );
                          },
                          child: circularContainer(
                            image: 'assets/Edit Square.png',
                          ),
                        ),
                      Image.asset(
                        'assets/skilled.png',
                        height: Responsive.isTablet(context) ? 26 : 20,
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                            right: Responsive.isMobile(context) ? 0 : 64),
                        child: Stack(
                          children: [
                            InkWell(
                              onTap: () {
                                Get.to(() => Notifications());
                              },
                              child: circularContainer(
                                image: 'assets/Notification.png',
                              ),
                            ),
                            Positioned(
                              right: 9,
                              top: 7,
                              child: Container(
                                alignment: Alignment.center,
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: deepOrangeColor,
                                ),
                                child: Text(
                                  '2',
                                  style: GoogleFonts.manrope(
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          SizedBox(
                            height: Responsive.isTablet(context)
                                ? Get.height * 0.08
                                : Get.height * 0.008,
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'My Posts',
                                  style: GoogleFonts.manrope(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.only(),
                                  child: Row(
                                    children: [
                                      Text(
                                        'Sort By: ',
                                        style: GoogleFonts.manrope(
                                          color: Colors.grey[600],
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      DropdownButton(
                                        style: GoogleFonts.manrope(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: textColor,
                                        ),
                                        underline: Container(),
                                        // Initial Value
                                        value: dropdownvalue,

                                        // Down Arrow Icon
                                        icon: const Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 20,
                                          color: Color(0xff130F26),
                                        ),

                                        // Array list of items
                                        items: items.map(
                                          (String items) {
                                            return DropdownMenuItem(
                                              // alignment: Alignment.topLeft,
                                              value: items,
                                              child: Text(
                                                items,
                                              ),
                                            );
                                          },
                                        ).toList(),
                                        onChanged: (String? newValue) {
                                          setState(
                                            () {
                                              dropdownvalue = newValue!;
                                            },
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          feedModel.isEmpty
                              ? const Text('No post')
                              : ListView.builder(
                                  itemCount: feedModel.length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (context, i) =>
                                      _PostTile(data: feedModel[i]),
                                ),
                        ],
                      ),
                    ),
                    if (Responsive.isTablet(context)) const _FeedPageSideBar(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PostTile extends StatefulWidget {
  const _PostTile({
    Key? key,
    required this.data,
  }) : super(key: key);
  final FeedModel data;

  @override
  State<_PostTile> createState() => _PostTileState();
}

class _PostTileState extends State<_PostTile> {
  var isFav = false;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        margin: const EdgeInsets.only(left: 15),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage('assets/skilldlogo.png'),

              // FileImage(
              //   File(
              //     widget.data.profileImage!,
              //   ),
              // ),

              //  AssetImage(
              //   widget.data.profileImage!,
              // ),
            ),
            const SizedBox(
              width: 10,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  widget.data.nme!,
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                Text(
                  "Monday at 2.00 AM"
                  // widget.data
                  //     .dateTime!
                  //     .toString()
                  ,
                  style: GoogleFonts.manrope(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff8D9196),
                  ),
                ),
              ],
            ),
            const Spacer(),
            PopupMenuButton(
              icon: const Icon(
                Icons.more_vert,
                color: Colors.grey,
              ),
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 1,
                  child: Text("First"),
                ),
                PopupMenuItem(
                  value: 2,
                  child: Text("Second"),
                )
              ],
            )
          ],
        ),
      ),
      const SizedBox(
        height: 12,
      ),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.data.txt!,
              style: GoogleFonts.manrope(
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            Stack(
              children: [
                Column(
                  children: [
                    widget.data.isShowImage == true
                        ? Container(
                            height: Responsive.isTablet(context)
                                ? Get.height * 0.5
                                : Get.height * 0.24,
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(8),
                                topRight: Radius.circular(8),
                              ),
                              // image: DecorationImage(
                              //   fit: BoxFit.cover,
                              //   image: Image.asset(
                              //    // File(
                              //       widget.data
                              //           .mainImage
                              //           .toString(),
                              //     ),
                              //   ),
                              // ),
                            ),
                            child: Image.asset('assets/laptop.png',
                                fit: BoxFit.cover),
                          )
                        : ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(8),
                              topRight: Radius.circular(8),
                            ),
                            child: Container(
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  topRight: Radius.circular(8),
                                ),
                              ),
                              width: Get.width,
                              height: Responsive.isTablet(context)
                                  ? Get.height * 0.5
                                  : Get.height * 0.24,
                              child: Image.asset('assets/laptop.png',
                                  fit: BoxFit.cover),
                              // child: VideoItem(
                              //   videoPlayerController:
                              //       VideoPlayerController
                              //           .file(
                              //     File(
                              //       widget.data
                              //           .videoFile!
                              //           .path,
                              //     ),
                              //   ),
                              // ),
                            ),
                          ),
                    Container(
                      width: Get.width,
                      height: 55,
                      decoration: const BoxDecoration(
                        color: greyContainerColor,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              widget.data.website!,
                              style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff494F58),
                              ),
                            ),
                            Text(
                              widget.data.websiteDesc!,
                              style: GoogleFonts.manrope(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: textColor,
                              ),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                widget.data.isDraft == true
                    ? InkWell(
                        onTap: () {
                          widget.data.videoDraft == true
                              ? Get.to(
                                  () => Myhome(
                                    postDataOfImage: null,
                                    postDataOfVideo: widget.data,
                                    showBottomNavigatioBar: false,
                                    index: 2,
                                    isVideo: true,
                                  ),
                                )
                              : Get.to(
                                  () => Myhome(
                                    postDataOfImage: widget.data,
                                    postDataOfVideo: null,
                                    showBottomNavigatioBar: false,
                                    index: 2,
                                    isVideo: false,
                                  ),
                                );
                        },
                        child: Column(
                          children: [
                            Container(
                              padding:
                                  EdgeInsets.only(bottom: Get.height * 0.05),
                              width: Get.width,
                              decoration: BoxDecoration(
                                  color:
                                      const Color(0xff5E6A7B).withOpacity(0.6),
                                  borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(8),
                                      topRight: Radius.circular(8))),
                              height: Get.height * 0.24,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Image.asset(
                                    'assets/MaskGroup.png',
                                    height: Get.height * 0.066,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Draft: 3',
                                    style: GoogleFonts.manrope(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: BGcolor,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Container(
                              width: Get.width,
                              height: 55,
                              decoration: BoxDecoration(
                                  color:
                                      const Color(0xff5E6A7B).withOpacity(0.6),
                                  borderRadius: const BorderRadius.only(
                                      bottomLeft: Radius.circular(8),
                                      bottomRight: Radius.circular(8))),
                            ),
                          ],
                        ),
                      )
                    : const SizedBox(),
              ],
            ),
            const SizedBox(
              height: 12,
            ),
            Row(
              children: [
                // Image.asset(
                //   'assets/heart.png',
                //   height: 18,
                // ),
                GestureDetector(
                    onTap: () {
                      setState(() {
                        isFav = !isFav;
                        if (isFav) {
                          widget.data.likes++;
                        } else {
                          widget.data.likes--;
                        }
                      });
                    },
                    child: Icon(
                      isFav ? Icons.favorite : Icons.favorite_outline,
                      color: isFav ? Colors.red : Colors.grey,
                    )),
                const SizedBox(
                  width: 13,
                ),
                Text(
                  "${widget.data.likes}",
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(
                  width: 38,
                ),
                GestureDetector(
                    onTap: () {
                      print('Share');
                      Share.share('check out my website https://example.com');
                    },
                    child: Icon(
                      Icons.share,
                      color: Colors.grey,
                    )
                    // Image.asset(
                    //   'assets/share-2.png',
                    //   height: 20,
                    // ),
                    ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  widget.data.shares.toString(),
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            const Divider(
              color: dividerColor,
            )
          ],
        ),
      ),
    ]);
    ;
  }
}

class _CompanyProfileMini extends StatelessWidget {
  const _CompanyProfileMini({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 22,
          backgroundColor: Colors.amber,
          backgroundImage: AssetImage(
            'assets/skilldlogo.jpg',
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                // CompanyProfile(
                //   image: 'assets/images/skilldlogo.jpg',
                // );
              },
              child: const Text(
                'Skill Share',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
            ),
            const Text(
              'contact@skillshare.com',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FeedPageSideBar extends StatelessWidget {
  const _FeedPageSideBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 42, left: 12),
      child: SizedBox(
          width: Get.width * 0.25,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _CompanyProfileMini(),
              const SizedBox(
                height: 18,
              ),
              const Text(
                'Recent Activities',
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(
                height: 18,
              ),
              // notification example data
              TabbarData(),
            ],
          )),
    );
  }
}
