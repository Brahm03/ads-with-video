import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:test_reklama_app/cubit/video_state.dart';
import 'package:test_reklama_app/google_ad_service.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key, required this.link});
  final String link;

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;

  @override
  void initState() {
    // TODO: implement initState
    videoPlayerController =
        VideoPlayerController.networkUrl(Uri.parse(widget.link))
          ..initialize().then((v) {
            chewieController = ChewieController(
                videoPlayerController: videoPlayerController, autoPlay: false);

            
            setState(() {});
          });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      floatingActionButton: IconButton.filled(
          onPressed: () {
            context.read<VideoCubit>().pickVideo();
          },
          icon: Icon(Icons.folder)),
      body: BlocConsumer<VideoCubit, VideoState>(builder: (context, state) {
        if (state.status == VideoStatus.loading) {
          return Center(
            child: LoadingAnimationWidget.staggeredDotsWave(
                color: Colors.blue, size: 40),
          );
        } else if (state.status == VideoStatus.success) {
          return videoPlayerController.value.isInitialized == true
              ? SafeArea(child: Chewie(controller: chewieController))
              : Center(
                  child: LoadingAnimationWidget.fourRotatingDots(
                      color: Colors.blue, size: 40),
                );
        } else if (state.status == VideoStatus.error) {
          return Center(
            child: Text('Something went wrong'),
          );
        } else {
          return SizedBox();
        }
      }, listener: (context, state) async {
        if (state.status == VideoStatus.success) {
          videoPlayerController = VideoPlayerController.file(state.videoFile!)
            ..initialize().then((v) {
              chewieController = ChewieController(
                  videoPlayerController: videoPlayerController,
                  autoPlay: false);

              GoogleAdService.instance.loadRewardAd(onAdLoaded: (ad) {
                ad.show(onUserEarnedReward: (_, reward) {
                  chewieController.play();
                });
              });
              setState(() {});
            });
        }
      }),
    );
  }
}
