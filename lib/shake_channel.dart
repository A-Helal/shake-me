import 'package:flutter/services.dart';

class ShakeChannel {
  static const EventChannel _eventChannel = EventChannel(
    'shake_detection_event',
  );
  static const MethodChannel _methodChannel = MethodChannel(
    'shake_detection_method',
  );

  static Stream<dynamic> get shakeEvents =>
      _eventChannel.receiveBroadcastStream();

  static Future<void> startShakeListener() async {
    await _methodChannel.invokeMethod('startShake');
  }

  static Future<void> stopShakeListener() async {
    await _methodChannel.invokeMethod('stopShake');
  }
}
