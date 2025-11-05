import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilled_business/controllers/navigation_controller.dart';
import 'package:skilled_business/views/responsive.dart';
import 'package:skilled_business/views/widgets/custom_button.dart';
import 'package:skilled_business/views/widgets/custom_widgets.dart';

import '../../../models/grids_model_class.dart';
import '../../../utils/app_colors.dart';

class SubscriptionPlans extends StatefulWidget {
  const SubscriptionPlans({Key? key}) : super(key: key);

  @override
  _SubscriptionPlansState createState() => _SubscriptionPlansState();
}

class _SubscriptionPlansState extends State<SubscriptionPlans> {
  var logicIndex = 0;

  List<ModelGrid> griditems = [
    ModelGrid(
      price: "FREE",
      duration: 'Per month',
      package: 'Basic Package',
      itemList: [
        "Up to 10 posts every month",
        "Content shown on feed",
      ],
    ),
    ModelGrid(
        price: "195",
        duration: 'Per month',
        package: 'Standard Package',
        itemList: [
          "Up to 20 posts every month",
          "Content shown on feed",
          "Content shown on discover page",
          "Attach website link to your account"
        ]),
    ModelGrid(
        price: "295",
        duration: 'Per month',
        package: 'Premium Package',
        itemList: [
          "Up to 50 posts every month",
          "SEO boost in Feed",
          "SEO boost on Discover Page",
          "Attach website link to your account",
          "£50 free advertising credit on targeted ads"
        ]),
    ModelGrid(
        price: "495",
        duration: 'Per month',
        package: 'Enterprise Package',
        itemList: [
          "Unlimited posts every month",
          "SEO boost in Feed",
          "SEO boost on Discover Page",
          "Attach website link to your account",
          "£300 free advertising credit on targeted ads"
        ]),
  ];
  @override
  void initState() {
    super.initState();
    logicIndex = 0;
  }

  int index = 0;
  bool isSignUp = true;
  int planIndex = 0;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final NavController controller = Get.find();
        controller.updateSubscriptionIndex(controller.subscriptionIndex - 1);

        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
                right: Responsive.isTablet(context) ? Get.width * 0.04 : 0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(
                      left: 15,
                      right: 15,
                      top: 10,
                      bottom: Get.height * 0.02,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Responsive.isTablet(context)
                            ? const SizedBox()
                            : customBackButton(() {
                                final NavController controller = Get.find();
                                controller.updateSubscriptionIndex(
                                    controller.subscriptionIndex - 1);
                              }),
                        const Text(
                          'Subscription Plan',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.w700),
                        ),
                        const CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.transparent,
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 16, left: 16),
                    child: Text(
                      Responsive.isTablet(context)
                          ? 'Choose your subscription plan'
                          : 'Choose your\nsubscription plan',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: Get.height * 0.033,
                        color: grey900,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Get.height * 0.030,
                  ),
                  GridView.builder(
                    itemCount: griditems.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: Responsive.isTablet(context) ? 4 : 2,
                      crossAxisSpacing: 0,
                      childAspectRatio: Responsive.isTablet(context) ? 0.75 : 1,
                      mainAxisSpacing: 16,
                      //mainAxisExtent: 132,
                    ),
                    itemBuilder: (context, i) {
                      return GestureDetector(
                        onTap: () {
                          planIndex = i;

                          setState(
                            () {
                              i == 0 ? isSignUp = true : isSignUp = false;
                              logicIndex = i;
                              print(i);
                              Get.bottomSheet(
                                myBottomSheet(
                                  ModelGrid(package: '${griditems[i]}'),
                                  i,
                                ),
                              );
                            },
                          );
                          setState(() {});
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 16, left: 16),
                          height: 0,
                          width: 0,
                          decoration: BoxDecoration(
                            color: gridscolor,
                            borderRadius: BorderRadius.circular(16),
                            border: logicIndex == i
                                ? Border.all(
                                    width: 1,
                                    color: const Color(0xffAED2CC),
                                  )
                                : Border.all(
                                    width: 1,
                                    color: const Color(0xffE8E9EA),
                                  ),
                          ),
                          child: Stack(
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      i == 0
                                          ? Text(
                                              '${griditems[i].price}',
                                              style: const TextStyle(
                                                  fontSize: 24,
                                                  fontWeight: FontWeight.w700),
                                            )
                                          : Text(
                                              '£ ${griditems[i].price}',
                                              style: const TextStyle(
                                                  fontSize: 24,
                                                  fontWeight: FontWeight.w700),
                                            ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        '${griditems[i].duration}',
                                        style: TextStyle(
                                            color: Colors.grey[500],
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Container(
                                        height: 1,
                                        width: 40,
                                        color: primaryColor,
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        '${griditems[i].package}',
                                        style: TextStyle(
                                            color: Colors.grey[500],
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 10,
                                right: 15,
                                child: Image.asset(
                                  'assets/question 1.png',
                                  width: 20,
                                  height: 20,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                top: 0,
                                right: 0,
                                child: logicIndex == i
                                    ? const Image(
                                        image: AssetImage(
                                            'assets/Rectangle 17957.png'),
                                        height: 40,
                                        color: checkboxbg,
                                      )
                                    : Container(
                                        width: 0,
                                        height: 0,
                                      ),
                              ),
                              Positioned(
                                top: 5,
                                right: 5,
                                child: logicIndex == i
                                    ? Image.asset(
                                        'assets/check.png',
                                        height: 15,
                                        width: 15,
                                      )
                                    : Container(
                                        width: 0,
                                        height: 0,
                                      ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(
                    height: Get.height * 0.033,
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {});
                    },
                    child: Container(
                      height: 68,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: gridscolor,
                          border: Border.all(
                            width: 1,
                            color: const Color(0xffE8E9EA),
                          ),
                          borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.only(left: 16, right: 16),
                      padding: const EdgeInsets.only(top: 6),
                      child: const ListTile(
                        leading: const Image(
                          image: const AssetImage('assets/youtube.png'),
                          height: 19.6,
                          width: 28,
                        ),
                        title: const Text(
                          'Which Subscription Plan Should Choose?',
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Get.height * 0.033,
                  ),
                  isSignUp
                      ? Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          child: CustomButton(
                            text: "SIGN UP",
                            funct: () {
                              Get.defaultDialog(
                                title: "",
                                content: mydialoge(
                                  griditems[planIndex].package.toString(),
                                  griditems[planIndex].itemList!,
                                ),
                              );
                            },
                          ),
                        )
                      : Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          child: CustomButton(
                            text: "CONTINUE",
                            funct: () {
                              // Get.to(
                              //   () => BottomForChoosePaymentMehtod(
                              //     index: 3,
                              //   ),
                              // );

                              Get.defaultDialog(
                                title: "",
                                content: mydialoge(
                                  griditems[planIndex].package.toString(),
                                  griditems[planIndex].itemList!,
                                ),
                              );
                            },
                          ),
                        ),
                  SizedBox(
                    height: Get.height * 0.01,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget myBottomSheet(ModelGrid modelGrid, int listIndex) {
    return ListView(
      shrinkWrap: true,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.isTablet(context) ? 48 : 0,
            vertical: Responsive.isTablet(context) ? 16 : 0,
          ),
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12), topRight: Radius.circular(12)),
          ),
          child: Column(
            children: [
              SizedBox(
                height: Get.height * 0.01,
              ),
              ListTile(
                leading: Text(
                  '${griditems[listIndex].package}',
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 18),
                ),
                trailing: InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    height: 31,
                    width: 31,
                    decoration: const BoxDecoration(
                        color: payemntbg, shape: BoxShape.circle),
                    child: const Center(
                        child: const Text(
                      'x',
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    )),
                  ),
                ),
              ),
              const Divider(
                endIndent: 24,
                indent: 18,
              ),
              SizedBox(
                height: Get.height * 0.02,
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: CustomButton(
                  text: "SELECT PLAN",
                  funct: () {
                    // Get.defaultDialog(
                    //   title: "",
                    //   content: mydialoge(
                    //     griditems[listIndex].package.toString(),
                    //     griditems[listIndex].itemList!,
                    //   ),
                    // );
                    Get.back();
                  },
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: griditems[listIndex].itemList!.length,
                  itemBuilder: (c, i) {
                    return Container(
                      margin:
                          const EdgeInsets.only(left: 18, right: 16, bottom: 2),
                      child: Row(
                        children: [
                          Container(
                              height: 28,
                              width: 28,
                              child: const Image(
                                image: const AssetImage('assets/check.png'),
                              )),
                          const SizedBox(width: 10),
                          Text(
                            "${griditems[listIndex].itemList![i]}",
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(
                height: 35,
              ),
              Container(
                height: 66,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey, width: 1),
                    color: gridscolor,
                    borderRadius: BorderRadius.circular(12)),
                margin: const EdgeInsets.only(left: 16, right: 16),
                padding: const EdgeInsets.only(top: 6),
                child: const ListTile(
                  leading: const Image(
                    image: const AssetImage('assets/youtube.png'),
                    height: 19.6,
                    width: 28,
                  ),
                  title: const Text(
                    'Which Subscription Plan Should Choose?',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 15,
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget mydialoge(String name, List<String> itemList) {
    return Container(
      width: Responsive.isTablet(context) ? Get.width * 0.7 : Get.width * 0.8,
      margin: const EdgeInsets.only(left: 10, right: 10),
      child: Column(
        crossAxisAlignment: Responsive.isTablet(context)
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            // margin: EdgeInsets.only(right: 10 , left: 10),
            child: const Text(
              'You have selected',
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(
            height: 6,
          ),
          Text(name,
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.w600)),
          // SizedBox(height: 10,),
          const Divider(),
          const SizedBox(
            height: 12,
          ),
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: Responsive.isTablet(context) ? Get.width * 0.2 : 0),
            height: 140,
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: itemList.length,
              itemBuilder: (c, i) {
                return Container(
                  margin: const EdgeInsets.only(left: 0, right: 0, bottom: 2),
                  child: Row(
                    children: [
                      const SizedBox(
                        height: 18,
                        width: 18,
                        child: Image(
                          image: AssetImage('assets/check.png'),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          "${itemList[i]}",
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          const Divider(),
          const SizedBox(
            height: 10,
          ),
          const Align(
              child: Text(
            'Upgrade for more posts, content shown on discover\npage and to attach your website to your profile.',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          )),
          SizedBox(
            height: Get.height * 0.02,
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: name == 'Enterprise Package'
                ? Row(
                    children: [
                      Expanded(
                        child: MaterialButton(
                          minWidth: double.infinity,
                          onPressed: () {
                            Get.back();
                            final NavController _controller = Get.find();
                            _controller.updateSubscriptionIndex(3);
                          },
                          height: 45,
                          color: const Color(0xffFBC799),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "Next",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: MaterialButton(
                          onPressed: () {
                            // planIndex == 0 ? Fut : SizedBox();
                            Get.back();
                          },
                          height: 45,
                          color: const Color(0xffFBC799),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "Go back",
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: MaterialButton(
                          onPressed: () {
                            Get.back();

                            final NavController _controller = Get.find();
                            _controller.updateSubscriptionIndex(
                                planIndex == 0 ? 2 : 3);
                          },
                          height: 45,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "Next Time",
                            style: TextStyle(
                                color: Color(0xff8D9196), fontSize: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
