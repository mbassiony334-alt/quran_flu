import 'package:flutter/material.dart';
import 'package:quran/core/manger/manger.dart';
import 'package:quran/feature/home/data/model.dart';

class MainCard extends StatelessWidget {
  const MainCard({super.key, required this.surah});

  final ModelSurahs surah;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Container(
        decoration: AppManager.surahCardDecoration,
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(surah.name, style: AppManager.surahTitleStyle),
            CircleAvatar(
              backgroundColor: AppManager.primaryGold,
              child: Text(
                surah.number.toString(),
                style: TextStyle(
                  color: AppManager.darkBrown,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
