import 'dart:io';

import 'package:flutter/material.dart';

class TrimmerView extends StatefulWidget {
  final File file;

  TrimmerView(this.file);

  @override
  _TrimmerViewState createState() => _TrimmerViewState();
}

class _TrimmerViewState extends State<TrimmerView> {
  // final Trimmer _trimmer = Trimmer();

  double _startValue = 0.0;
  double _endValue = 0.0;

  bool _isPlaying = false;
  bool _progressVisibility = false;

  _saveVideo() async {
    setState(() {
      _progressVisibility = true;
    });

    // await _trimmer
    //     .saveTrimmedVideo(
    //         startValue: _startValue,
    //         endValue: _endValue,
    //         onSave: (String? outputPath) {
    //           print(outputPath);
    //           File trimmedFile = File(outputPath!);

    //           print(
    //             'OUTPUT PATH: $outputPath',
    //           );
    //           print('New Trimmed File path is $trimmedFile');

    //           Get.back(result: trimmedFile.path);
    //         })
    //     .then(
    //   (value) {
    //     _progressVisibility = false;
    //     // _value = value;
    //     setState(() {});
    //   },
    // );
  }

  void _loadVideo() {
    // _trimmer.loadVideo(videoFile: widget.file);
  }

  @override
  void initState() {
    super.initState();
    print(widget.file.path);
    _loadVideo();
  }

  String? newTrimedVideoPath;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Video Trimmer"),
      ),
      body: Builder(
        builder: (context) => Center(
          child: Container(
            padding: EdgeInsets.only(bottom: 30.0),
            color: Colors.black,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                Visibility(
                  visible: _progressVisibility,
                  child: LinearProgressIndicator(
                    backgroundColor: Colors.red,
                  ),
                ),
                ElevatedButton(
                  onPressed: _progressVisibility
                      ? null
                      : () async {
                          _saveVideo();
                        },
                  child: Text("SAVE"),
                ),
                // Expanded(
                //   child: VideoViewer(trimmer: _trimmer),
                // ),
                // Center(
                //   child: TrimEditor(
                //     trimmer: _trimmer,
                //     viewerHeight: 50.0,
                //     viewerWidth: MediaQuery.of(context).size.width,
                //     // maxVideoLength: Duration(seconds: 10),
                //     onChangeStart: (value) {
                //       _startValue = value;
                //     },
                //     onChangeEnd: (value) {
                //       _endValue = value;
                //     },
                //     onChangePlaybackState: (value) {
                //       setState(() {
                //         _isPlaying = value;
                //       });
                //     },
                //   ),
                // ),

                TextButton(
                  child: _isPlaying
                      ? Icon(
                          Icons.pause,
                          size: 80.0,
                          color: Colors.white,
                        )
                      : Icon(
                          Icons.play_arrow,
                          size: 80.0,
                          color: Colors.white,
                        ),
                  onPressed: () async {
                    // bool playbackState = await _trimmer.videPlaybackControl(
                    //   startValue: _startValue,
                    //   endValue: _endValue,
                    // );
                    // setState(
                    //   () {
                    //     _isPlaying = playbackState;
                    //   },
                    // );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
