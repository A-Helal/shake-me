import 'package:flutter/material.dart';
import 'package:shake_me/shake_channel.dart';
import 'package:vibration/vibration.dart';

void main() => runApp(const ShakeMe());

class ShakeMe extends StatefulWidget {
  const ShakeMe({super.key});

  @override
  State<ShakeMe> createState() => _ShakeMeState();
}

class _ShakeMeState extends State<ShakeMe> {
  String status = "Waiting for shake...";

  @override
  void initState() {
    super.initState();
    //listen for shake events
    ShakeChannel.shakeEvents.listen((event) async {
      setState(() => status = "Shake detected");

      if (await Vibration.hasVibrator()) {
        Vibration.vibrate(duration: 200);
      }
    });
    //start listening
    ShakeChannel.startShakeListener();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Shake Detection Example')),
        body: Center(child: Text(status, style: const TextStyle(fontSize: 20))),
      ),
    );
  }
}
