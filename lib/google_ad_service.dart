import 'dart:io';

import 'package:google_mobile_ads/google_mobile_ads.dart';

class GoogleAdService {
  static final GoogleAdService instance = GoogleAdService._internal();
  GoogleAdService._internal();

  final String androidRewardID = "ca-app-pub-3940256099942544/5224354917";
  final String iosRewardID = "ca-app-pub-3940256099942544/1712485313";

  final String androidCustomID = "ca-app-pub-3940256099942544/2247696110";
  final String iosCustomID = "ca-app-pub-3940256099942544/3986624511";

  void loadRewardAd({required void Function(RewardedAd) onAdLoaded}) {
    RewardedAd.load(
      adUnitId: Platform.isAndroid ? androidRewardID : iosRewardID,
      request: AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: onAdLoaded,
        onAdFailedToLoad: (error) {
          print('Rewarad ad failed $error');
        },
      ),
    );
  }

  void loadNativeCustomAd({required void Function(Ad)? onAdLoaded}) async {
    NativeAd(
      adUnitId: Platform.isAndroid ? androidCustomID : iosCustomID,
      factoryId:
          'listTileNativeAdFactory', // Must match the factory ID registered on the native side
      request: const AdRequest(),
      listener: NativeAdListener(
        onAdLoaded: onAdLoaded,
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          print('Ad failed to load: $error');
        },
        onAdClicked: (ad) => print('Ad clicked.'),
        onAdImpression: (ad) => print('Ad impression recorded.'),
        onAdOpened: (ad) => print('Ad opened.'),
        onAdClosed: (ad) => print('Ad closed.'),
        onAdWillDismissScreen: (ad) => print('Ad will dismiss screen.'),
        // ... other listeners as needed
      ),
    ).load();
  }
}
