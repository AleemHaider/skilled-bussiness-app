import 'package:get/get.dart';

class CreatePostController extends GetxController {
  final List<String> postTags = [];
  final List<String> videoTags = [];

  void updateVideoTags(String tag) {
    if (videoTags.contains(tag) || videoTags.length >= 3) {
      return;
    }
    videoTags.add(tag);
    update();
  }

  void updatePostTags(String tag) {
    if (postTags.contains(tag) || postTags.length >= 3) {
      return;
    }
    postTags.add(tag);
    update();
  }
}
