import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skilled_business/controllers/navigation_controller.dart';
import 'package:skilled_business/models/feed_page_model.dart';
import 'package:skilled_business/utils/app_colors.dart';
import 'package:skilled_business/views/pages/bottom_navigation/bottom_navigation.dart';
import 'package:skilled_business/views/responsive.dart';
import 'package:skilled_business/views/widgets/tag_field.dart';
import 'package:textfield_tags/textfield_tags.dart';

class Create_Promotion extends StatefulWidget {
  @override
  _Create_PromotionState createState() => _Create_PromotionState();
}

class _Create_PromotionState extends State<Create_Promotion> {
  double? _distanceToField;
  TextfieldTagsController? _controller;
  TextEditingController addTagController = TextEditingController();
  List<String> initialTags = [];
  TextEditingController tagController = TextEditingController();
  List<String> careerList = [
    'Doctor',
    'File Maker',
    'UX Designer',
    'Musician',
  ];
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _distanceToField = MediaQuery.of(context).size.width;
  }

  @override
  void dispose() {
    super.dispose();
    // _controller!.dispose();
  }

  @override
  void initState() {
    _controller = TextfieldTagsController();
    super.initState();
  }

  final List<String> tags = [
    'Math',
    'Physics',
    'Mobile App',
    'UI/UX',
    'App Development',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          leadingWidth: Responsive.isTablet(context) ? 120 : 56,
          leading: Padding(
            padding:
                EdgeInsets.only(left: Responsive.isTablet(context) ? 12 : 0),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {
                  Get.back();
                },
                child: CircleAvatar(
                  backgroundColor: backButtonColor,
                  child: Center(
                    child: Icon(
                      Icons.keyboard_arrow_left,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
          title: Text(
            "Create Promotion",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: Responsive.isTablet(context) ? Get.width * 0.15 : 0),
        child: ListView(
          children: [
            Container(
              color: const Color(0xffF4F4F5),
              child: Column(
                children: [
                  SizedBox(
                    height: Get.height * 0.05,
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 15),
                    child: Row(
                      children: [
                        const Text(
                          "Target Audience",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: Get.width * 0.04),
                        const Text(
                          "(select up to 5 tags)",
                          style: TextStyle(color: Colors.grey),
                        )
                      ],
                    ),
                  ),

                  const Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
                    child: TagField(
                      tagType: TagType.other,
                    ),
                  ),

                  // Container(
                  //   width: Get.width,
                  //   margin: EdgeInsets.only(
                  //       bottom: Get.height * 0.01, left: 15, right: 15, top: 10),
                  //   height: 100,
                  //   padding: const EdgeInsets.symmetric(horizontal: 12),
                  //   decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.circular(16),
                  //       color: Colors.white),
                  //   child: SimpleTags(
                  //     content: tags,
                  //     wrapSpacing: 4,
                  //     wrapRunSpacing: 4,
                  //     onTagPress: (tag) {},
                  //     onTagLongPress: (tag) {},
                  //     onTagDoubleTap: (tag) {},
                  //     tagContainerMargin: const EdgeInsets.only(top: 12),
                  //     tagContainerPadding:
                  //         const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  //     tagTextStyle: const TextStyle(color: Colors.black),
                  //     tagIcon: const Icon(Icons.clear, size: 12),
                  //     tagContainerDecoration: BoxDecoration(
                  //       color: Colors.grey[200],
                  //       borderRadius: const BorderRadius.all(
                  //         Radius.circular(8),
                  //       ),
                  //     ),
                  //   ),
                  // ),

                  SizedBox(
                    height: Get.height * 0.01,
                  ),
                  SizedBox(
                    height: Get.height * 0.04,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: Get.width * 0.04,
                      ),
                      const Text(
                        "Select Post",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      SizedBox(
                        width: Get.width * 0.04,
                      ),
                      const Text(
                        "Choose a Post to Promote ",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      )
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white,
                    ),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: createPromo.length,
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 20,
                        childAspectRatio: 0.69,
                      ),
                      itemBuilder: (context, i) {
                        return Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(left: 15),
                              child: Row(
                                children: [
                                  const CircleAvatar(
                                    radius: 10,
                                    backgroundImage: AssetImage(
                                      "assets/laptop.png",
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 3,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        createPromo[i].name!,
                                        style: GoogleFonts.manrope(
                                          fontSize: 7,
                                          fontWeight: FontWeight.w600,
                                          color: textColor,
                                        ),
                                      ),
                                      Text(
                                        'Monday at 2 AM',
                                        style: GoogleFonts.manrope(
                                          fontSize: 7,
                                          fontWeight: FontWeight.w400,
                                          color: const Color(0xff8D9196),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  PopupMenuButton(
                                    itemBuilder: (context) => [
                                      const PopupMenuItem(
                                        child: Text("First"),
                                        value: 1,
                                      ),
                                      const PopupMenuItem(
                                        child: Text("Second"),
                                        value: 2,
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Column(
                                children: [
                                  Text(
                                    createPromo[i].text!,
                                    style: GoogleFonts.manrope(
                                      fontSize: 7,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Column(
                                    children: [
                                      Container(
                                        height: 100,
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(5),
                                            topRight: Radius.circular(5),
                                          ),
                                          image: DecorationImage(
                                            fit: BoxFit.cover,
                                            image:
                                                AssetImage("assets/laptop.png"),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: Get.width,
                                        height: 42,
                                        decoration: const BoxDecoration(
                                          color: greyContainerColor,
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(5),
                                            bottomRight: Radius.circular(5),
                                          ),
                                        ),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                createPromo[i].website!,
                                                style: GoogleFonts.manrope(
                                                  fontSize: 8,
                                                  fontWeight: FontWeight.w400,
                                                  color:
                                                      const Color(0xff494F58),
                                                ),
                                              ),
                                              Text(
                                                createPromo[i].websiteDesc!,
                                                style: GoogleFonts.manrope(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w400,
                                                  color: textColor,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Price',
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        TextFormField(
                          decoration: InputDecoration(
                            hintText: '£40',
                            hintStyle: GoogleFonts.manrope(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff8D9196),
                            ),
                            fillColor: Colors.white,
                            filled: true,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        Text(
                          'Estimated Reach',
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          width: Get.width,
                          alignment: Alignment.center,
                          child: Column(
                            children: [
                              Text(
                                '8000 - 11000',
                                style: GoogleFonts.manrope(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'views',
                                style: GoogleFonts.manrope(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff1C232E),
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: Get.height * 0.05,
                        ),
                        Text(
                          'Select Payment Method',
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xff1C232E),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/img_8.png',
                                height: 40,
                              ),
                              SizedBox(
                                width: Get.width * 0.04,
                              ),
                              Text(
                                '****   ****   ****   345',
                                style: GoogleFonts.manrope(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: Get.height * 0.1,
                        ),
                        InkWell(
                          onTap: () {
                            final NavController controller = Get.find();
                            controller.updateSubscriptionIndex(11);
                            Get.offAll(() => BottomNavigation(index: 3));

                            // Get.to(() => SubscriptionConfirmedScreen(
                            //       title: "Payment Confirmed",
                            //     ));
                          },
                          child: Container(
                            alignment: Alignment.center,
                            height: 60,
                            width: Get.width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: const Color(0xffFBC799),
                            ),
                            child: Text(
                              'PAY',
                              style: GoogleFonts.manrope(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 50)
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
