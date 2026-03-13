import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:test_reklama_app/cubit/video_state.dart';
import 'package:test_reklama_app/home_screen.dart';
import 'package:test_reklama_app/video_player_screen.dart';
import 'package:toastification/toastification.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => VideoCubit())],
      child: ToastificationWrapper(
        child: MaterialApp(
          home: VideoPlayerScreen(link: '',),
        ),
      ),
    );
  }
}
