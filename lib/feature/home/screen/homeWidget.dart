import 'package:flutter/material.dart';
import 'package:quran/core/manger/manger.dart';
import 'package:quran/feature/splash/screen/splashWidget.dart';

class Homewidget extends StatelessWidget {
  const Homewidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppManager.theme,
      home: Splashwidget(),
    );
  }
}
