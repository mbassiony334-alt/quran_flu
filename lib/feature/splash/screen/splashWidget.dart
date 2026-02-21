import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:quran/feature/home/screen/mainpage.dart';

class Splashwidget extends StatefulWidget {
  const Splashwidget({super.key});

  @override
  State<Splashwidget> createState() => _SplashwidgetState();
}

class _SplashwidgetState extends State<Splashwidget> {
  late Timer? timer;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    timer = Timer(Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Mainpage()),
        );
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.black),
      body: Container(
        height: 800,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/quran.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Align(
          alignment: Alignment(50, 200),
          child: SpinKitThreeBounce(
            itemBuilder: (context, index) {
              return DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 212, 217, 220),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
