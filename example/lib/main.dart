import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:mi_push/mi_push.dart';

const appId = '2882303761520485640';
const appKey = '5362048551640';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    initMiPush();
  }

  Future<void> initMiPush() async {
    if (!mounted) return;

    MiPush.getTestStream.listen(
      (e) {
        print(e);
      },
      onError: (error) {
        print(error);
      },
    );

    MiPush.getTokenStream.listen(
      (e) {
        print(e);
      },
      onError: (error) {
        print((error as PlatformException).message);
      },
    );

    MiPush.onNotificationOpenedApp.listen((e) {
      print(e);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Plugin example app')),
        body: Center(
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  MiPush.getToken(appId: appId, appKey: appKey);
                },
                child: const Text('getToken'),
              ),
              ElevatedButton(
                onPressed: () {
                  MiPush.emitTestEvent();
                },
                child: const Text('emit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
