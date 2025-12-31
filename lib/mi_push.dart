import 'mi_push_platform_interface.dart';

class MiPush {
  static void getToken({required String appId, required String appKey}) {
    MiPushPlatform.instance.getToken(appId: appId, appKey: appKey);
  }

  static Stream<String> get getTokenStream {
    return MiPushPlatform.instance.getTokenStream();
  }

  static Stream<String> get getTestStream {
    return MiPushPlatform.instance.getTestStream();
  }

  static Stream<Map<String, dynamic>> get onNotificationOpenedApp {
    return MiPushPlatform.instance.onNotificationOpenedApp();
  }

  static void emitTestEvent() {
    MiPushPlatform.instance.emitTestEvent();
  }
}
