import 'package:flutter/material.dart';
import 'package:test_reklama_app/video_player_screen.dart';

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  List<String> linklar = ["", "", ""];

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: linklar.length,
        itemBuilder: (context, index) {
          return VideoPlayerScreen(
            link: linklar[index],
          );
        });
  }
}
