// ignore_for_file: must_be_immutable

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:skilled_business/controllers/create_post_controller.dart';
import 'package:skilled_business/utils/app_colors.dart';
import 'package:skilled_business/views/pages/bottom_navigation/bottom_navigation.dart';
import 'package:skilled_business/views/pages/promotion/targeted_promotion.dart';
import 'package:skilled_business/views/responsive.dart';
import 'package:skilled_business/views/widgets/tag_field.dart';
import 'package:video_player/video_player.dart';

import '../../../models/feed_page_model.dart';
import 'widget.dart';

class CreateVideo extends StatefulWidget {
  CreateVideo({Key? key, this.feedDate}) : super(key: key);

  FeedModel? feedDate;

  @override
  _CreateVideoState createState() => _CreateVideoState();
}

enum AppState {
  free,
  picked,
  cropped,
}

class _CreateVideoState extends State<CreateVideo> {
  File? videoFile;

  @override
  Widget build(BuildContext context) {
    var screenheight = MediaQuery.of(context).size.height;
    var screenwidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Responsive.isTablet(context)
          ? ListView(
              shrinkWrap: true,
              children: [
                const SizedBox(
                  height: 32,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: _AddVideo()),
                    const SizedBox(
                      width: 48,
                    ),
                    Expanded(flex: 7, child: _FurtherDetails()),
                  ],
                ),
                const SizedBox(
                  height: 24,
                ),
                _SavePromote(),
                Row(
                  children: [
                    Expanded(
                      child: _SaveAsDraftButton(
                          screenwidth: screenwidth, screenheight: screenheight),
                    ),
                    Expanded(
                      child: _PublishButton(
                          screenwidth: screenwidth, screenheight: screenheight),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 66,
                ),
              ],
            )
          : ListView(
              shrinkWrap: true,
              children: [
                const SizedBox(height: 16),
                _AddVideo(),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: _FurtherDetails()),
                const SizedBox(
                  height: 16,
                ),
                _SavePromote(),
                Row(
                  children: [
                    Expanded(
                      child: _SaveAsDraftButton(
                          screenwidth: screenwidth, screenheight: screenheight),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 18),
                        child: _PublishButton(
                            screenwidth: screenwidth,
                            screenheight: screenheight),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
    );
  }
}

class _SaveAsDraftButton extends StatelessWidget {
  const _SaveAsDraftButton({
    Key? key,
    required this.screenwidth,
    required this.screenheight,
  }) : super(key: key);

  final double screenwidth;
  final double screenheight;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(children: [
        InkWell(
          onTap: () async {},
          child: Container(
            width: Responsive.isTablet(context)
                ? Get.width * 0.38
                : screenwidth * 0.41,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: savecolor,
            ),
            child: Center(
              child: myText(
                  text: "SAVE AS DRAFT",
                  style: GoogleFonts.manrope(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black)),
            ),
          ),
        ),
      ]),
    );
  }
}

class _PublishButton extends StatelessWidget {
  const _PublishButton({
    Key? key,
    required this.screenwidth,
    required this.screenheight,
  }) : super(key: key);

  final double screenwidth;
  final double screenheight;

  @override
  Widget build(BuildContext context) {
    return Container(
      width:
          Responsive.isTablet(context) ? Get.width * 0.38 : screenwidth * 0.42,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: primaryColor,
      ),
      child: InkWell(
        onTap: () {
          Get.offAll(() => BottomNavigation());
        },
        child: Center(
          child: myText(
            text: "PUBLISH",
            style: GoogleFonts.manrope(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

class _FurtherDetails extends StatefulWidget {
  _FurtherDetails({Key? key, this.feedDate}) : super(key: key);
  FeedModel? feedDate;

  @override
  State<_FurtherDetails> createState() => __FurtherDetailsState();
}

class __FurtherDetailsState extends State<_FurtherDetails> {
  String dropdownValue = 'Free';
  String dropdownValue2 = 'Online';
  String dropdownValue3 = 'Select Category';

  bool isLoading = false;

  TextEditingController tagController = TextEditingController();
  List<String> careerList = [
    'Doctor',
    'File Maker',
    'UX Designer',
    'Musician',
  ];

  bool value = false;
  double _currentSliderValue = 10;
  int start = 10;
  int end = 50;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _typeAheadController = TextEditingController();
  String? _selectedCity;
  TextEditingController titleController = TextEditingController();
  TextEditingController decriptionController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController addTagController = TextEditingController();
  List<String> initialTags = [];

  double? _distanceToField;
  // TextfieldTagsController? _controller;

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
    // file.length = 1;
    file.add(File(''));
    // _controller = TextfieldTagsController();

    if (widget.feedDate == null) {
    } else {
      print(initialTags);
      // initialTags = widget.feedDate!.initialTags!.toList();
      initialTags = widget.feedDate!.initialTags!;
      value = widget.feedDate!.saveAsPreset as bool;
      start = widget.feedDate!.start!;
      end = widget.feedDate!.end!;
      dateController =
          widget.feedDate!.inPersonEventDate as TextEditingController;
      priceController = widget.feedDate!.price as TextEditingController;
      dropdownValue = widget.feedDate!.pricingType.toString();
      dropdownValue2 = widget.feedDate!.productType.toString();
      dropdownValue3 = widget.feedDate!.category.toString();
      titleController = widget.feedDate!.name as TextEditingController;
      decriptionController = widget.feedDate!.text as TextEditingController;
      file = [
        File(
          widget.feedDate!.profileImage.toString(),
        ),
      ];
    }

    super.initState();
    state = AppState.free;
    // dateController.text = '';
  }

  late AppState state;

  Future<Null> _cropImage(int i) async {
    File? croppedFile = await ImageCropper().cropImage(
        sourcePath: file[i].path,
        aspectRatioPresets: Platform.isAndroid
            ? [
                CropAspectRatioPreset.square,
                CropAspectRatioPreset.ratio3x2,
                CropAspectRatioPreset.original,
                CropAspectRatioPreset.ratio4x3,
                CropAspectRatioPreset.ratio16x9
              ]
            : [
                CropAspectRatioPreset.original,
                CropAspectRatioPreset.square,
                CropAspectRatioPreset.ratio3x2,
                CropAspectRatioPreset.ratio4x3,
                CropAspectRatioPreset.ratio5x3,
                CropAspectRatioPreset.ratio5x4,
                CropAspectRatioPreset.ratio7x5,
                CropAspectRatioPreset.ratio16x9
              ],
        androidUiSettings: const AndroidUiSettings(
            toolbarTitle: 'Cropper',
            toolbarColor: Colors.deepOrange,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false),
        iosUiSettings: const IOSUiSettings(
          title: 'Cropper',
        ));
    if (croppedFile != null) {
      file[i] = croppedFile;
      setState(() {
        state = AppState.cropped;
      });
    }
  }

  Future<void> _showChoiceDialog(BuildContext context, int i) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title:
              const Text("Choose option", style: TextStyle(color: Colors.blue)),
          content: SingleChildScrollView(
            child: ListBody(
              children: [
                const Divider(
                  height: 1,
                  color: Colors.blue,
                ),
                ListTile(
                  onTap: () {
                    _openGallery(context, i);
                  },
                  title: const Text("Gallery"),
                  leading: const Icon(
                    Icons.account_box,
                    color: Colors.blue,
                  ),
                ),
                const Divider(
                  height: 1,
                  color: Colors.blue,
                ),
                ListTile(
                  onTap: () {
                    _openCamera(context, i);
                  },
                  title: const Text("Camera"),
                  leading: const Icon(
                    Icons.camera,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // PickedFile? imageFile;
  List<File> file = [];

  Future<void> _openGallery(BuildContext context, int index) async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    setState(() {
      if (pickedFile != null) {
        file[index] = File(pickedFile.path);
      } else {
        Get.snackbar("Message", "Image not selected");
      }
    });

    Navigator.pop(context);
  }

  Future<void> _openCamera(BuildContext context, int index) async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
    );
    setState(() {
      if (pickedFile != null) {
        file[index] = File(pickedFile.path);
      } else {
        Get.snackbar("Message", "Image not selected");
      }
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    var screenheight = MediaQuery.of(context).size.height;
    var screenwidth = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        myText(
            text: "Further Details",
            style: GoogleFonts.manrope(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black)),
        const SizedBox(
          height: 10,
        ),
        Container(
          width: double.infinity,
          // height: screenheight * 0.9,
          color: greycolor,
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      children: [
                        myText(
                            text: "Pricing type",
                            style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black)),
                        SizedBox(
                          width: Responsive.isTablet(context)
                              ? Get.width * 0.17
                              : Get.width * 0.3,
                        ),
                        myText(
                            text: "Price",
                            style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black)),
                      ],
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Responsive.isTablet(context)
                              ? Get.width * 0.2
                              : screenwidth * 0.42,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                          ),
                          child: Row(
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                width: Responsive.isTablet(context)
                                    ? Get.width * 0.15
                                    : screenwidth * 0.36,
                                height: screenheight * 0.085,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: Colors.white,
                                ),
                                child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                  value: dropdownValue,
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_sharp,
                                    color: Colors.grey.shade600,
                                    size: 32,
                                  ),
                                  elevation: 16,
                                  style: const TextStyle(
                                      color: arrow,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.5),
                                  underline: Container(
                                    height: 2,
                                    color: Colors.deepPurpleAccent,
                                  ),
                                  onChanged: (String? newValue) {
                                    setState(() {
                                      dropdownValue = newValue!;
                                    });
                                  },
                                  items: <String>[
                                    'Free',
                                    'Paid',
                                  ].map<DropdownMenuItem<String>>(
                                      (String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                )),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: screenwidth * 0.03,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          alignment: Alignment.center,
                          width: Responsive.isTablet(context)
                              ? Get.width * 0.2
                              : screenwidth * 0.395,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                          ),
                          child: Row(
                            children: [
                              const Text(
                                '\$ ',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: arrow,
                                ),
                              ),
                              Expanded(
                                child: TextFormField(
                                  controller: priceController,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(),
                                  decoration: InputDecoration(
                                    errorBorder: InputBorder.none,
                                    errorStyle:
                                        const TextStyle(fontSize: 0, height: 0),
                                    focusedErrorBorder: InputBorder.none,
                                    fillColor: Colors.deepOrangeAccent[2],
                                    //filled: true,
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide.none,
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide.none,
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    border: UnderlineInputBorder(
                                        borderSide: BorderSide.none,
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    hintText: ('59'),
                                    //  prefixIcon: Icon(Icons.search,color: AppColors.dividercolor,),

                                    hintStyle: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: arrow,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: screenheight * 0.02,
                    ),
                    myText(
                        text: "Product Type",
                        style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.black)),
                    SizedBox(
                      height: screenheight * 0.01,
                    ),
                    Container(
                      width: screenwidth * 0.9,
                      height: screenheight * 0.085,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                      ),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 15),
                        child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                          value: dropdownValue2,
                          icon: Icon(
                            Icons.keyboard_arrow_down_sharp,
                            color: Colors.grey.shade600,
                            size: 32,
                          ),
                          elevation: 16,
                          style: const TextStyle(
                              color: arrow,
                              fontWeight: FontWeight.w400,
                              fontSize: 16.5),
                          underline: Container(
                            height: 2,
                            color: Colors.deepPurpleAccent,
                          ),
                          onChanged: (String? newValue) {
                            setState(() {
                              dropdownValue2 = newValue!;
                            });
                          },
                          items: <String>[
                            'Online',
                            'Online Event',
                            'In-Person Event',
                          ].map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                        )),
                      ),
                    ),
                    SizedBox(
                      height: screenheight * 0.02,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        dropdownValue2 == 'Online'
                            ? const SizedBox()
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  myText(
                                      text: "Date and Time",
                                      style: GoogleFonts.manrope(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black)),
                                  SizedBox(
                                    height: screenheight * 0.01,
                                  ),
                                  Container(
                                    padding: EdgeInsets.only(
                                      right: Get.width * 0.02,
                                      left: Get.width * 0.01,
                                    ),
                                    width: screenwidth * 0.9,
                                    height: screenheight * 0.085,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      color: Colors.white,
                                    ),
                                    child: TextFormField(
                                      readOnly: true,
                                      controller: dateController,
                                      onTap: () async {
                                        DateTime? pickedDate =
                                            await showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          initialDatePickerMode:
                                              DatePickerMode.day,
                                          firstDate: DateTime(1970),
                                          lastDate: DateTime.now(),
                                        );
                                        if (pickedDate != null) {
                                          // print(pickedDate);
                                          String formattedDate =
                                              DateFormat('dd-MM-yyyy')
                                                  .format(pickedDate);
                                          // print(formattedDate);
                                          dateController.text = formattedDate;
                                          // educationToController.text = pickedDate.toString();
                                        }
                                      },
                                      decoration: InputDecoration(
                                        suffixIcon: Icon(
                                          Icons.keyboard_arrow_down_sharp,
                                          color: Colors.grey.shade600,
                                          size: 32,
                                        ),
                                        hintStyle: GoogleFonts.manrope(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: arrow),
                                        hintText: 'Select Date and Time',
                                        border: const OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: screenheight * 0.02,
                                  ),
                                  dropdownValue2 == 'Online Event'
                                      ? const SizedBox()
                                      : Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            myText(
                                                text: "Add location",
                                                style: GoogleFonts.manrope(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black)),
                                            SizedBox(
                                              height: screenheight * 0.01,
                                            ),
                                            InkWell(
                                              onTap: () async {
                                                const kGoogleApiKey = "API_KEY";

                                                // Prediction? p =
                                                //     await PlacesAutocomplete
                                                //         .show(
                                                //   context: context,
                                                //   apiKey: kGoogleApiKey,
                                                //   mode: Mode.overlay,
                                                //   // Mode.fullscreen
                                                //   language: "fr",
                                                //   components: [
                                                //     Component(
                                                //         Component.country, "fr")
                                                //   ],
                                                // );
                                              },
                                              child: Container(
                                                width:
                                                    Responsive.isTablet(context)
                                                        ? Get.width * 0.45
                                                        : screenwidth * 0.9,
                                                height: screenheight * 0.085,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  color: Colors.white,
                                                ),
                                                child: Row(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 16),
                                                      child: myText(
                                                          text:
                                                              "Location here..",
                                                          style: GoogleFonts
                                                              .manrope(
                                                                  fontSize: 16,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  color:
                                                                      arrow)),
                                                    ),
                                                    SizedBox(
                                                      width: Responsive
                                                              .isTablet(context)
                                                          ? Get.width * 0.27
                                                          : screenwidth * 0.44,
                                                    ),
                                                    Image.asset(
                                                      'assets/img_3.png',
                                                      width: Responsive
                                                              .isTablet(context)
                                                          ? 22
                                                          : screenwidth * 0.05,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: screenheight * 0.02,
                                            ),
                                          ],
                                        )
                                ],
                              ),
                        myText(
                            text: "Categories",
                            style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black)),
                        SizedBox(
                          height: screenheight * 0.01,
                        ),
                        Container(
                          width: screenwidth * 0.9,
                          height: screenheight * 0.085,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                          ),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 15),
                            child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                              value: dropdownValue3,
                              icon: Icon(
                                Icons.keyboard_arrow_down_sharp,
                                color: Colors.grey.shade600,
                                size: 32,
                              ),
                              elevation: 16,
                              style: const TextStyle(
                                  color: arrow,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16.5),
                              underline: Container(
                                height: 2,
                                color: Colors.deepPurpleAccent,
                              ),
                              onChanged: (String? newValue) {
                                setState(() {
                                  dropdownValue3 = newValue!;
                                });
                              },
                              items: <String>[
                                'Select Category',
                                'Courses',
                                'Books',
                                'Social Media Content',
                                'Workshops',
                                'Work Experience',
                                'Learning Resources',
                                'Exhibition/ Event',
                                'App',
                                'Webinars',
                                'Competitions',
                                'University/ Colleges',
                                'Apprenticeships/ Internships',
                                'Employment',
                                'Other',
                              ].map<DropdownMenuItem<String>>((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                            )),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: screenheight * 0.02,
                    ),
                    Row(
                      children: [
                        myText(
                          text: "Age range",
                          style: GoogleFonts.manrope(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black),
                        ),
                        myText(
                          text: "(target audience)",
                          style: GoogleFonts.manrope(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: arrow),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: screenheight * 0.02,
                    ),
                    Row(
                      //mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        myText(
                            text: "0",
                            style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black)),
                        SizedBox(
                          //margin: EdgeInsets.only(right: 20),
                          width: Responsive.isTablet(context)
                              ? Get.width * 0.4
                              : screenwidth * 0.76,
                          child: RangeSlider(
                            divisions: 100,
                            inactiveColor: Colors.white,
                            activeColor: slidercolor,
                            values:
                                RangeValues(start.toDouble(), end.toDouble()),
                            labels:
                                RangeLabels(start.toString(), end.toString()),
                            onChanged: (value) {
                              setState(() {
                                start = value.start.ceil();
                                end = value.end.ceil();
                              });
                            },
                            min: 0,
                            max: 100,
                          ),
                        ),
                        myText(
                            text: "100",
                            style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black)),
                      ],
                    ),
                    Row(
                      children: [
                        myText(
                          text: 'Add tag',
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(
                          width: 2,
                        ),
                        myText(
                            text: ' (Up to 3 tags)',
                            style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: dividercolor)),
                      ],
                    ),
                    SizedBox(
                      height: screenheight * 0.03,
                    ),
                    const TagField(
                      tagType: TagType.video,
                    ),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),
                    GetBuilder<CreatePostController>(builder: (controller) {
                      return controller.videoTags.isEmpty
                          ? const Center(
                              child: Text("No tag yet"),
                            )
                          : Container();
                    }),
                    SizedBox(
                      height: Get.height * 0.02,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AddVideo extends StatefulWidget {
  _AddVideo({
    Key? key,
    this.feedDate,
  }) : super(key: key);
  FeedModel? feedDate;

  @override
  State<_AddVideo> createState() => _AddVideoState();
}

class _AddVideoState extends State<_AddVideo> {
  String dropdownValue = 'Free';
  String dropdownValue2 = 'Online';
  String dropdownValue3 = 'Select Category';

  bool isLoading = false;

  TextEditingController tagController = TextEditingController();
  List<String> careerList = [
    'Doctor',
    'File Maker',
    'UX Designer',
    'Musician',
  ];

  bool value = false;
  double _currentSliderValue = 10;
  int start = 10;
  int end = 50;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _typeAheadController = TextEditingController();
  String? _selectedCity;
  TextEditingController titleController = TextEditingController();
  TextEditingController decriptionController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController addTagController = TextEditingController();
  List<String> initialTags = [];

  double? _distanceToField;
  // TextfieldTagsController? _controller;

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
    // file.length = 1;
    file.add(File(''));
    // _controller = TextfieldTagsController();

    if (widget.feedDate == null) {
    } else {
      if (kDebugMode) {
        print(initialTags);
      }
      // initialTags = widget.feedDate!.initialTags!.toList();
      initialTags = widget.feedDate!.initialTags!;
      value = widget.feedDate!.saveAsPreset as bool;
      start = widget.feedDate!.start!;
      end = widget.feedDate!.end!;
      dateController =
          widget.feedDate!.inPersonEventDate as TextEditingController;
      priceController = widget.feedDate!.price as TextEditingController;
      dropdownValue = widget.feedDate!.pricingType.toString();
      dropdownValue2 = widget.feedDate!.productType.toString();
      dropdownValue3 = widget.feedDate!.category.toString();
      titleController = widget.feedDate!.name as TextEditingController;
      decriptionController = widget.feedDate!.text as TextEditingController;
      file = [
        File(
          widget.feedDate!.profileImage.toString(),
        ),
      ];
    }

    super.initState();
    state = AppState.free;
    // dateController.text = '';
  }

  late AppState state;

  Future<void> _showChoiceDialog(BuildContext context, int i) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title:
              const Text("Choose option", style: TextStyle(color: Colors.blue)),
          content: SingleChildScrollView(
            child: ListBody(
              children: [
                const Divider(
                  height: 1,
                  color: Colors.blue,
                ),
                ListTile(
                  onTap: () async {
                    Get.back();
                    _openGallery(context, i);
                  },
                  title: const Text("Gallery"),
                  leading: const Icon(
                    Icons.account_box,
                    color: Colors.blue,
                  ),
                ),
                const Divider(
                  height: 1,
                  color: Colors.blue,
                ),
                ListTile(
                  onTap: () {
                    // _openCamera(context, i);
                  },
                  title: const Text("Camera"),
                  leading: const Icon(
                    Icons.camera,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<File> file = [];
  File? thumbnailFile;

  Future<void> _openGallery(BuildContext context, int index) async {
    FilePickerResult? pickedFile =
        await FilePicker.platform.pickFiles(type: FileType.video);

    if (pickedFile != null) {
      setState(() {
        if (pickedFile != null) {
          file[index] = File(pickedFile.files.first.path!);
        } else {
          Get.snackbar("Message", "Image not selected");
        }
      });
    } else {
      // User canceled the picker
    }

    Navigator.pop(context);
  }

  Future<void> _openCamera(BuildContext context, int index) async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
    );
    setState(() {
      if (pickedFile != null) {
        file[index] = File(pickedFile.path);
      } else {
        Get.snackbar("Message", "Image not selected");
      }
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    var screenheight = MediaQuery.of(context).size.height;
    var screenwidth = MediaQuery.of(context).size.width;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              myText(
                text: "Add video",
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              InkWell(
                onTap: () {
                  setState(
                    () {
                      file.add(File(""));
                    },
                  );
                },
                child: Container(
                  height: 20,
                  width: 20,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: Colors.white,
                      border: Border.all(color: blueColor)),
                  child: const Icon(
                    Icons.add,
                    color: blueColor,
                    size: 16,
                  ),
                ),
              )
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          ListView.builder(
            itemCount: file.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, i) {
              return Container(
                margin: const EdgeInsets.only(bottom: 15),
                height: Responsive.isTablet(context)
                    ? Get.height * 0.3
                    : Get.width * 0.6,
                width: Get.width * 1,
                decoration: BoxDecoration(
                  color: const Color(0xffF4F4F5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: (file[i].path.isEmpty)
                    ? Stack(
                        alignment: Alignment.center,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  _showChoiceDialog(context, i);
                                  // _openGallery(context, i);
                                },
                                child: Container(
                                  child: Image(
                                    image: const AssetImage('assets/img_2.png'),
                                    width: Responsive.isTablet(context)
                                        ? 46
                                        : screenwidth * 0.12,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 6,
                              ),
                              myText(
                                  text: "Upload video",
                                  style: GoogleFonts.manrope(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: darkcolor))
                            ],
                          ),
                          if (i > 0)
                            Positioned(
                              right: 10,
                              top: 10,
                              child: InkWell(
                                onTap: () {
                                  setState(() {
                                    file.removeAt(i);
                                  });
                                },
                                child: Image(
                                  image: const AssetImage('assets/img_6.png'),
                                  width: screenwidth * 0.1,
                                ),
                              ),
                            )
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: Get.width * 0.6,
                            width: Get.width * 1,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(13)),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: SizedBox(
                                    width: screenwidth * 9,
                                    child: VideoBar(
                                      vidoeFile: file[i],
                                    ),
                                  ),
                                ),
                                // Positioned(
                                //   left: 10,
                                //   top: 10,
                                //   child: InkWell(
                                //     onTap: () {},
                                //     child: Image(
                                //       image:
                                //           const AssetImage('assets/img_5.png'),
                                //       width: screenwidth * 0.1,
                                //     ),
                                //   ),
                                // ),

                                Positioned(
                                  right: 10,
                                  top: 10,
                                  child: InkWell(
                                    onTap: () {
                                      file[i] = File('');
                                      setState(() {
                                        state = AppState.free;
                                      });
                                    },
                                    child: Image(
                                      image:
                                          const AssetImage('assets/img_6.png'),
                                      width: screenwidth * 0.1,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          )

                          // SizedBox(
                          //   height: screenheight*0.02,
                          // ),
                        ],
                      ),
              );
            },
          ),
          SizedBox(
            height: screenheight * 0.02,
          ),
          Text(
            "Add a thumbnail",
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          SizedBox(
            height: screenheight * 0.02,
          ),
          Container(
            alignment: Alignment.center,
            height: 100,
            width: 100,
            decoration: BoxDecoration(
                color: greycolor, borderRadius: BorderRadius.circular(16)),
            child: InkWell(
              onTap: () {},
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                        color: greycolor,
                        borderRadius: BorderRadius.circular(16)),
                    child: (thumbnailFile == null)
                        ? GestureDetector(
                            onTap: () {
                              _openGalleryForImage(context);
                            },
                            child: Container(
                              alignment: Alignment.center,
                              child: Image.asset(
                                'assets/img_2.png',
                                width: Responsive.isTablet(context) ? 40 : 32,
                              ),
                            ),
                          )
                        : Stack(
                            children: [
                              SizedBox(
                                height: 100,
                                width: 100,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Container(
                                    decoration: const BoxDecoration(),
                                    child: Image.file(
                                      thumbnailFile!,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 4,
                                top: 4,
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      thumbnailFile = null;
                                    });
                                  },
                                  child: const Image(
                                    image: AssetImage('assets/img_6.png'),
                                    width: 26,
                                  ),
                                ),
                              )
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: screenheight * 0.02,
          ),
          myText(
              text: "Add a title",
              style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black)),
          SizedBox(
            height: screenheight * 0.01,
          ),
          Container(
            height: screenheight * 0.07,
            width: screenwidth * 1,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16), color: greycolor),
            child: TextFormField(
              controller: titleController,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                errorBorder: InputBorder.none,
                errorStyle: const TextStyle(fontSize: 0, height: 0),
                focusedErrorBorder: InputBorder.none,
                fillColor: greycolor,
                filled: true,
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(16)),
                focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(16)),
                border: UnderlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(16)),
                hintText: ('Write here...'),
                // prefixIcon: Icon(Icons.search,color: AppColors.dividercolor,),

                hintStyle: const TextStyle(
                    color: arrow, fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          SizedBox(
            height: screenheight * 0.02,
          ),
          myText(
              text: "Description",
              style: GoogleFonts.manrope(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black)),
          SizedBox(
            height: screenheight * 0.01,
          ),
          Container(
            width: screenwidth * 1,
            height: Responsive.isTablet(context) ? 142 : screenheight * 0.16,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16), color: greycolor),
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: TextFormField(
                maxLines: 5,
                controller: decriptionController,
                style: const TextStyle(),
                decoration: InputDecoration(
                  errorBorder: InputBorder.none,
                  errorStyle: const TextStyle(fontSize: 0, height: 0),
                  focusedErrorBorder: InputBorder.none,
                  fillColor: Colors.deepOrangeAccent[2],
                  //filled: true,
                  enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(12)),
                  focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(12)),
                  border: UnderlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(12)),
                  hintText: ('Write here...'),
                  //  prefixIcon: Icon(Icons.search,color: AppColors.dividercolor,),

                  hintStyle: const TextStyle(
                      color: arrow, fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          myText(
              text: "+Add Website Link",
              style: GoogleFonts.manrope(
                  fontSize: 12, fontWeight: FontWeight.w500, color: blueColor)),
          SizedBox(
            height: screenheight * 0.01,
          ),
          SizedBox(
            height: screenheight * 0.03,
          ),
        ],
      ),
    );
  }

  Future<void> _openGalleryForImage(BuildContext context) async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    setState(() {
      if (pickedFile != null) {
        thumbnailFile = File(pickedFile.path);
      } else {
        Get.snackbar("Message", "Image not selected");
      }
    });
  }
}

class _SavePromote extends StatefulWidget {
  _SavePromote({Key? key}) : super(key: key);

  @override
  State<_SavePromote> createState() => __SavePromoteState();
}

class __SavePromoteState extends State<_SavePromote> {
  bool value = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Checkbox(
              side: const BorderSide(color: checkColor),
              value: value,
              onChanged: (val) {
                setState(() {
                  value = !value;
                });
              },
              activeColor: Colors.black,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                  side: const BorderSide(
                    color: checkColor,
                  )),
            ),
            myText(
                text: "Save as a preset",
                style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black)),
          ],
        ),
        Container(
          alignment: Alignment.centerLeft,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          child: TextButton(
            onPressed: () {
              Get.to(
                () => Targeted_Promotion(),
              );
            },
            child: Text(
              'Want to promote your post?',
              style: GoogleFonts.manrope(
                  decoration: TextDecoration.underline,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: blueColor),
            ),
          ),
        ),
        const SizedBox(
          height: 28,
        ),
      ],
    );
  }
}

class VideoBar extends StatefulWidget {
  const VideoBar({
    Key? key,
    required this.vidoeFile,
  }) : super(key: key);

  final File vidoeFile;

  @override
  _VideoBarState createState() => _VideoBarState();
}

class _VideoBarState extends State<VideoBar> {
  late final VideoPlayerController controller;

  void initState() {
    super.initState();
    controller = VideoPlayerController.file(
      widget.vidoeFile,
      videoPlayerOptions: VideoPlayerOptions(),
    )..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
        child: Container(
      child: controller.value.isInitialized
          ? Stack(
              children: [
                // GestureDetector(
                //     onTap: controller.value.isPlaying
                //         ? () {
                //             setState(() {
                //               controller.pause();
                //             });
                //           }
                //         : null,
                //     child: VideoPlayer(controller)),
                // if (!controller.value.isPlaying)
                VideoPlayer(controller),
                Center(
                  child: GestureDetector(
                      onTap: () {
                        controller.value.isPlaying
                            ? controller.pause()
                            : controller.play();
                        setState(() {});
                      },
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor: controller.value.isPlaying
                            ? Colors.white24
                            : Colors.white,
                        child: Icon(
                          controller.value.isPlaying
                              ? Icons.pause
                              : Icons.play_arrow,
                          color: Colors.black,
                        ),
                      )),
                )
              ],
            )
          : const Center(
              child: CircularProgressIndicator(),
            ),
    ));
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }
}
