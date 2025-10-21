import 'package:appinio_video_player/appinio_video_player.dart';
import 'package:flutter/material.dart';

enum Source { Asset, Network }

class VideoPlayerPage extends StatefulWidget {
  const VideoPlayerPage({super.key});

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late CustomVideoPlayerController _customVideoPlayerController;
  Source _currentSource = Source.Asset;
  Uri url = Uri.parse(
    "https://youtube.com/shorts/diHpHaPoHoQ?si=BqUJHK2DspCrmexH",
  );
  late bool _isLoading = true;

  String assetVideoPath = "asset/videos/deadpool.mp4";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initializeVideoPlayer(_currentSource);
  }

  void initializeVideoPlayer(Source source) {
    VideoPlayerController _videoPlayerController;
    if (source == Source.Asset) {
      _videoPlayerController = VideoPlayerController.asset(assetVideoPath)
        ..initialize().then((value) {
          setState(() {
            _isLoading = false;
          });
        });
    } else if (source == Source.Network) {
      _videoPlayerController = VideoPlayerController.networkUrl(url)
        ..initialize().then((value) {
          setState(() {
            _isLoading = false;
          });
        });
    } else {
      return;
    }

    _customVideoPlayerController = CustomVideoPlayerController(
      context: context,
      videoPlayerController: _videoPlayerController,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: Colors.blue))
          : Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomVideoPlayer(
                  customVideoPlayerController: _customVideoPlayerController,
                ),
                _sourceButtons(),
              ],
            ),
    );
  }

  Widget _sourceButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      children: [
        
        ElevatedButton(
          onPressed: () {
            setState(() {
              _currentSource = Source.Network;
            });
          },
          child: Text("Network"),
        ),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _currentSource = Source.Asset;
              initializeVideoPlayer(_currentSource);
            });
          },
          child: Text("Asset", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
