import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:textfield_tags/textfield_tags.dart';

import '../../../utils/app_colors.dart';
import 'customWidgets.dart';

class CareerListScreen extends StatefulWidget {
  @override
  _CareerListScreenState createState() => _CareerListScreenState();
}

class _CareerListScreenState extends State<CareerListScreen> {
  bool changeView = false;
  List choiceChips = [
    "Choose1",
    "Choose2",
    "Choose3",
    "Choose4",
  ];
  double? _distanceToField;
  TextfieldTagsController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _distanceToField = MediaQuery.of(context).size.width;
  }

  @override
  void dispose() {
    super.dispose();
    _controller!.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    _controller = TextfieldTagsController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            onTap: () {
              Get.back();
            },
            child: Container(
              padding: EdgeInsets.all(15),
              decoration:
                  BoxDecoration(shape: BoxShape.circle, color: backButtonColor),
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
        title: Text(
          "Career List",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          InkWell(
            onTap: () {
              setState(() {
                changeView = !changeView;
              });
            },
            child: Icon(
              Icons.edit,
              color: Colors.black,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20, top: 20),
            child: Text(
              "Edit",
              style: TextStyle(color: Colors.black),
            ),
          )
        ],
        centerTitle: true,
      ),
      body: Container(
        width: Get.width,
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: Get.height * 0.03,
            ),
            Text(
              "Your Career list",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: Get.height * 0.01,
            ),
            Text(
              "From the careers here, we create you a\npersonalised feed of content.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(
              height: Get.height * 0.03,
            ),
            careerListTile("Doctor"),
            SizedBox(
              height: Get.height * 0.01,
            ),
            careerListTile("Film maker"),
            SizedBox(
              height: Get.height * 0.01,
            ),
            careerListTile("UX Designer"),
            SizedBox(
              height: Get.height * 0.01,
            ),
            careerListTile("Musician"),
            SizedBox(
              height: Get.height * 0.09,
            ),
            changeView
                ? Container()
                : ListTile(
                    title: Text("Retake The Quiz"),
                    subtitle:
                        Text("Your careers list will be reset after this"),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 17,
                    ),
                  ),
            SizedBox(
              height: changeView ? Get.height * 0.13 : Get.height * 0.04,
            ),
            changeView
                ? InkWell(
                    onTap: () {
                      // _settingModalBottomSheet(context);
                      Get.bottomSheet(buttomSheet(),
                          elevation: 20.0,
                          enableDrag: false,
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30.0),
                            topRight: Radius.circular(30.0),
                          )));
                    },
                    child: customButton("Save and countious", buttonColor))
                : Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      height: Get.height * 0.07,
                      // width: Get.width * 0.04,
                      child: Center(child: Icon(Icons.add)),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle, color: buttonColor),
                    ),
                  )
          ],
        ),
      ),
    );
  }

  Container buttomSheet() {
    return Container(
      height: Get.height * 0.5,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Add Topics",
                      style: TextStyle(fontSize: 16),
                    ),
                    Spacer(),
                    Container(
                      height: Get.height * 0.06,
                      decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.5),
                          shape: BoxShape.circle),
                      child: Center(child: Icon(Icons.add)),
                    ),
                  ],
                ),
                SizedBox(
                  height: Get.height * 0.01,
                ),
                Divider(),
                SizedBox(
                  height: Get.height * 0.02,
                ),
                Text(
                  "Title",
                  style: TextStyle(fontSize: 12),
                ),
                SizedBox(
                  height: Get.height * 0.01,
                ),
                Container(
                  width: double.infinity,
                  height: 65,
                  margin: EdgeInsets.only(bottom: 40),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextFieldTags(
                    textfieldTagsController: _controller,
                    initialTags: const [],
                    textSeparators: const [' ', ','],
                    letterCase: LetterCase.normal,
                    validator: (String tag) {
                      if (tag == 'php') {
                        return 'No, please just no';
                      } else if (_controller!.getTags!.contains(tag)) {
                        return 'you already entered that';
                      }
                      return null;
                    },
                    inputfieldBuilder:
                        (context, tec, fn, error, onChanged, onSubmitted) {
                      return ((context, sc, tags, onTagDelete) {
                        return Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: TextField(
                            controller: tec,
                            // focusNode: fn,
                            decoration: InputDecoration(
                              isDense: true,
                              border: const OutlineInputBorder(
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderSide: BorderSide.none,
                              ),
                              // helperText: 'Enter language...',
                              helperStyle: const TextStyle(
                                color: Color.fromARGB(255, 74, 137, 92),
                              ),
                              hintText:
                                  _controller!.hasTags ? '' : "Enter tag...",
                              errorText: error,
                              prefixIconConstraints: BoxConstraints(
                                  maxWidth: _distanceToField! * 0.74),
                              prefixIcon: tags.isNotEmpty
                                  ? SingleChildScrollView(
                                      controller: sc,
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                          children: tags.map((String tag) {
                                        return Container(
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(8.0),
                                            ),
                                            color: Color(0xffF0F0F0),
                                          ),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 5.0),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10.0, vertical: 5.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              InkWell(
                                                child: Text(
                                                  '$tag',
                                                  style: GoogleFonts.manrope(
                                                    color: Color(0xff333943),
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                onTap: () {
                                                  print("$tag selected");
                                                },
                                              ),
                                              const SizedBox(width: 4.0),
                                              InkWell(
                                                child: Image.asset(
                                                  'assets/cancel.png',
                                                  height: 17,
                                                  width: 17,
                                                  fit: BoxFit.cover,
                                                ),
                                                onTap: () {
                                                  onTagDelete(tag);
                                                },
                                              )
                                            ],
                                          ),
                                        );
                                      }).toList()),
                                    )
                                  : null,
                            ),
                            onChanged: onChanged,
                            onSubmitted: onSubmitted,
                          ),
                        );
                      });
                    },
                  ),
                ),
                Text("Suggestions from the top list:"),
              ],
            ),

            SizedBox(
              height: Get.height * 0.02,
            ),
            //Calling Chips form here..........................
            chipList(),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: Get.height * 0.04,
                ),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          height: Get.height * 0.07,
                          // padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(width: 0.3)),
                          child: Center(
                              child: Text(
                            "Cancel",
                            style: TextStyle(fontSize: 20),
                          )),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: Get.width * 0.04,
                    ),
                    Expanded(
                      child: Container(
                        height: Get.height * 0.07,
                        // padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                        decoration: BoxDecoration(
                          color: buttonColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                            child: Text(
                          "Add",
                          style: TextStyle(fontSize: 20),
                        )),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container careerListTile(String name) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      height: Get.height * 0.09,
      decoration: BoxDecoration(
          color: checkColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(width: 0.7)),
      child: Row(
        children: [
          Text(
            name,
            style: TextStyle(fontSize: 18),
          ),
          Spacer(),
          changeView ? Icon(Icons.delete) : Image.asset("assets/question.png"),
        ],
      ),
    );
  }

  Widget buildChoiceChips() => Wrap(
        // runSpacing: spacing,
        // spacing: spacing,
        children: choiceChips
            .map((choiceChip) => ChoiceChip(
                  label: Text(choiceChip.label),
                  labelStyle: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white),
                  onSelected: (isSelected) => setState(() {
                    choiceChips = choiceChips.map((otherChip) {
                      final newChip = otherChip.copy(isSelected: false);

                      return choiceChip == newChip
                          ? newChip.copy(isSelected: isSelected)
                          : newChip;
                    }).toList();
                  }),
                  selected: choiceChip.isSelected,
                  selectedColor: Colors.green,
                  backgroundColor: Colors.blue,
                ))
            .toList(),
      );

  Widget _buildChip(
    String label,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Chip(
        labelPadding: EdgeInsets.all(2.0),
        label: Text(
          label,
          style: TextStyle(
            color: Colors.black,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
    );
  }

  chipList() {
    return Row(
      children: [
        _buildChip(
          'UX  Design',
        ),
        _buildChip(
          'Product design',
        ),
        _buildChip(
          'UX/ Design',
        ),
      ],
    );
  }
}
