import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'mi_push_platform_interface.dart';

/// An implementation of [MiPushPlatform] that uses method channels.
class MethodChannelMiPush extends MiPushPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('mi_push');

  final tokenEventChannel = const EventChannel('token_event');
  final testEventChannel = const EventChannel('test_event');
  final notificationOpenEventChannel = const EventChannel('notification_click');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>(
      'getPlatformVersion',
    );
    return version;
  }

  @override
  void getToken({required String appId, required String appKey}) {
    methodChannel.invokeMethod('getToken', {'appId': appId, 'appKey': appKey});
  }

  @override
  Stream<String> getTokenStream() {
    return tokenEventChannel.receiveBroadcastStream().cast<String>();
  }

  @override
  Stream<String> getTestStream() {
    return testEventChannel.receiveBroadcastStream().cast<String>();
  }

  @override
  void emitTestEvent() {
    methodChannel.invokeMethod('emit');
  }

  @override
  Stream<Map<String, dynamic>> onNotificationOpenedApp() {
    return notificationOpenEventChannel
        .receiveBroadcastStream()
        .map((dynamic event) => json.decode(event))
        .cast<Map<String, dynamic>>();
  }
}
