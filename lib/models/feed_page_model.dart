import 'dart:io';

import 'package:flutter/cupertino.dart';

class FeedModel {
  bool? isDraft;
  String? profileImage;
  TextEditingController? name;
  DateTime? dateTime;
  String? txt;
  String? nme;
  TextEditingController? text;
  String? mainImage;
  String? website;
  String? websiteDesc;
  int likes;
  int? shares;
  String? productType;
  String? category;
  String? pricingType;
  TextEditingController? price;
  TextEditingController? inPersonEventDate;
  List<String>? initialTags;
  int? start;
  int? end;
  bool? saveAsPreset;
  File? videoFile;
  bool? isShowImage = false;
  String? thumbnailImage;
  bool? videoDraft;
  FeedModel({
    this.txt,
    this.nme,
    this.videoDraft,
    this.thumbnailImage,
    this.isShowImage,
    this.videoFile,
    this.initialTags,
    this.saveAsPreset,
    this.start,
    this.end,
    this.inPersonEventDate,
    this.price,
    this.pricingType,
    this.productType,
    this.category,
    this.isDraft,
    this.dateTime,
    this.likes = 0,
    this.mainImage,
    this.name,
    this.profileImage,
    this.shares,
    this.text,
    this.website,
    this.websiteDesc,
  });
}

List<FeedModel> feedModel = [
  FeedModel(
    dateTime: DateTime.now(),
    likes: 150,
    mainImage: 'assets/laptop.png',
    nme: 'Skill Share',
    profileImage: 'assets/skilldlogo.png',
    shares: 22,
    txt: 'Just published: our list of the top 10 new UI/UX design course .',
    website: 'skillshare.com',
    websiteDesc: 'The top 10 new UI/UX design course .',
    isShowImage: true,
  ),
  FeedModel(
    dateTime: DateTime.now(),
    likes: 200,
    isShowImage: true,
    mainImage: 'assets/laptop.png',
    nme: 'Skill Share',
    profileImage: 'assets/skilldlogo.png',
    shares: 23,
    txt: 'Just published: our list of the top 10 new UI/UX design course .',
    website: 'skillshare.com',
    websiteDesc: 'The top 10 new UI/UX design course .',
  ),
  FeedModel(
    dateTime: DateTime.now(),
    likes: 39,
    isShowImage: true,
    mainImage: 'assets/laptop.png',
    nme: 'Skill Share',
    profileImage: 'assets/skilldlogo.png',
    shares: 22,
    txt: 'Just published: our list of the top 10 new UI/UX design course .',
    website: 'skillshare.com',
    websiteDesc: 'The top 10 new UI/UX design course .',
  ),
  FeedModel(
    dateTime: DateTime.now(),
    likes: 32,
    isShowImage: true,
    mainImage: 'assets/laptop.png',
    nme: 'Skill Share',
    profileImage: 'assets/skilldlogo.png',
    shares: 23,
    txt: 'Just published: our list of the top 10 new UI/UX design course .',
    website: 'skillshare.com',
    websiteDesc: 'The top 10 new UI/UX design course .',
  ),
];

class CreatePromo {
  String? profileImage;
  String? name;
  String? text;
  String? mainImage;
  String? website;
  String? websiteDesc;
  CreatePromo({
    this.mainImage,
    this.name,
    this.profileImage,
    this.text,
    this.website,
    this.websiteDesc,
  });
}

List<CreatePromo> createPromo = [
  CreatePromo(
    mainImage: 'assets/unsplash_Hcfwew744z4.png',
    name: 'Skill Share',
    profileImage: 'assets/Ellipse 582.png',
    text: 'Just published: our list of the top 10 new UI/UX design course .',
    website: 'skillshare.com',
    websiteDesc: 'The top 10 new UI/UX design course .',
  ),
  CreatePromo(
    mainImage: 'assets/unsplash_yW-Qgw_IJXg.png',
    name: 'Skill Share',
    profileImage: 'assets/Ellipse 582.png',
    text: 'Just published: our list of the top 10 new UI/UX design course .',
    website: 'skillshare.com',
    websiteDesc: 'The top 10 new UI/UX design course .',
  ),
  CreatePromo(
    mainImage: 'assets/unsplash_Hcfwew744z4.png',
    name: 'Skill Share',
    profileImage: 'assets/Ellipse 582.png',
    text: 'Just published: our list of the top 10 new UI/UX design course .',
    website: 'skillshare.com',
    websiteDesc: 'The top 10 new UI/UX design course .',
  ),
  CreatePromo(
    mainImage: 'assets/unsplash_yW-Qgw_IJXg.png',
    name: 'Skill Share',
    profileImage: 'assets/Ellipse 582.png',
    text: 'Just published: our list of the top 10 new UI/UX design course .',
    website: 'skillshare.com',
    websiteDesc: 'The top 10 new UI/UX design course .',
  ),
];
