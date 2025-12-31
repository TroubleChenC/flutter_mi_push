import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'mi_push_method_channel.dart';

abstract class MiPushPlatform extends PlatformInterface {
  /// Constructs a MiPushPlatform.
  MiPushPlatform() : super(token: _token);

  static final Object _token = Object();

  static MiPushPlatform _instance = MethodChannelMiPush();

  /// The default instance of [MiPushPlatform] to use.
  ///
  /// Defaults to [MethodChannelMiPush].
  static MiPushPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [MiPushPlatform] when
  /// they register themselves.
  static set instance(MiPushPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  void getToken({required String appId, required String appKey}) {
    throw UnimplementedError('getToken() has not been implemented.');
  }

  Stream<String> getTokenStream() {
    throw UnimplementedError('getTokenStream() has not been implemented.');
  }

  Stream<String> getTestStream() {
    throw UnimplementedError('getTestStream() has not been implemented.');
  }

  void emitTestEvent() {
    throw UnimplementedError('emitTestEvent() has not been implemented.');
  }

  Stream<Map<String, dynamic>> onNotificationOpenedApp() {
    throw UnimplementedError(
      'onNotificationOpenedApp() has not been implemented.',
    );
  }
}
