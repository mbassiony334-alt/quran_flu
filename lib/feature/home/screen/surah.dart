import 'package:flutter/material.dart';

import 'package:quran/core/surahPage/surah.dart';
import 'package:quran/feature/home/data/model.dart';

class SurahDetailsPage extends StatelessWidget {
  final ModelSurahs surah;

  const SurahDetailsPage({super.key, required this.surah, required List<AyahModel> ayah});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // لون خلفية مريح للعين (مثل ورق المصحف)
      backgroundColor: const Color(0xFFFFFBEF),
      appBar: AppBar(
        title: Text(
          surah.name,
          style: const TextStyle(
            fontFamily: 'Amiri', // تأكد من تعريف الخط في pubspec
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.green[900],
        elevation: 0,
      ),
      body: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.brown.withOpacity(0.2), width: 2),
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // عرض البسملة في بداية السورة (باستثناء التوبة)
              if (surah.number != 9)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    "بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ",
                    style: TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),

              // استخدام Wrap لعرض الآيات بشكل متصل واحترافي
              Directionality(
                textDirection: TextDirection.rtl,
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runSpacing: 10,
                  spacing: 5,
                  children: surah.ayah.map((e) {
                    // هنا نستخدم الـ Widget الخاص بك
                    return SurahWidget(ayah: e);
                  }).toList(),
                ),
              ),

              const SizedBox(height: 40),
              const Text(
                "صدق الله العظيم",
                style: TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 20,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
