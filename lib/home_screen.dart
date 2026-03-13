import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:test_reklama_app/google_ad_service.dart';
import 'package:toastification/toastification.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  late Timer timer;
  ValueNotifier<int> seconds = ValueNotifier(0);
  late StreamSubscription streamSubscription;

  Stream<int> sanash() async* {
    for (var i = 0; i < 40; i++) {
      await Future.delayed(Duration(seconds: 1));
      seconds.value = i;
      yield i;
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this); // * state
    streamSubscription = sanash().listen((v) {
      print('Second $v');
      if (v == 5) {
        streamSubscription.cancel();
        GoogleAdService.instance.loadRewardAd(onAdLoaded: (ad) {
          ad.show(onUserEarnedReward: (_, reward) {
            streamSubscription.resume();
            toastification.show(
                title: Text('Siz ${reward.amount} tanga yutib oldingiz '));
          });
        });
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    print('State $state');
    if (state == AppLifecycleState.paused) {
      streamSubscription.pause();
    } else if (state == AppLifecycleState.resumed) {
      streamSubscription.resume();
    } else if (state == AppLifecycleState.detached) {
      streamSubscription.pause();
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        exit(0);
      },
      child: Scaffold(
        body: Center(
          child: ValueListenableBuilder(
            valueListenable: seconds,
            builder: (context, _, __) {
              return Text(
                'Seconds: ${seconds.value}',
                style: TextStyle(fontSize: 40),
              );
            },
          ),
        ),
      ),
    );
  }
}
