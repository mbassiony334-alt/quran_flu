import 'package:flutter/material.dart';
import 'package:quran/core/manger/manger.dart';
import 'package:quran/feature/home/data/model.dart';

class SurahWidget extends StatelessWidget {
  const SurahWidget({super.key, required this.ayah});
  final AyahModel ayah;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: RichText(
          textDirection: TextDirection.rtl,
          text: TextSpan(
            children: [
              TextSpan(text: ayah.text, style: AppManager.ayahTextStyle),
              TextSpan(
                text: " ﴿${ayah.numberInSurah}﴾ ",
                style: AppManager.ayahNumberStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
