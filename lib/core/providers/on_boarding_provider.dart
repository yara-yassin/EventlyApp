import 'package:evently_app/core/networking/cache_helper.dart';

class OnBoardingProvider {
  static const String onBoardingSeen = 'onBoardingSeen';

  static Future<bool> isSeen() async {
    final value = await CacheHelper.getData(key: onBoardingSeen);
    return value is bool ? value : false;
  }


  static Future<void> markSeen() async {
    await CacheHelper.saveData(key: onBoardingSeen, value: true);
  }

  // Helpful for testing or a "Replay tutorial" button in Settings
  static Future<void> reset() async {
    await CacheHelper.removeData(key: onBoardingSeen);
  }
}
