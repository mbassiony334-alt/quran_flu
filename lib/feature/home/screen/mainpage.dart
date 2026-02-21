import 'package:flutter/material.dart';

import 'package:quran/core/maincard/mainCard.dart';

import 'package:quran/feature/home/data/data.dart';
import 'package:quran/feature/home/data/model.dart';
import 'package:quran/feature/home/screen/surah.dart';

class Mainpage extends StatefulWidget {
  const Mainpage({super.key});

  @override
  State<Mainpage> createState() => _MainpageState();
}

class _MainpageState extends State<Mainpage> {
  late Future<List<ModelSurahs>> surahsFuture;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    surahsFuture = getdata();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        // appBar: AppBar(title: Text("القران الكريم ")),
        body: Container(
          height: 800,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/main.jpg"),
              fit: BoxFit.cover,
            ),
          ),
          child: FutureBuilder(
            future: surahsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              }

              if (!snapshot.hasData) {
                return const Center(child: Text("No Data Found"));
              }

              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SurahDetailsPage(
                            ayah: snapshot.data![index].ayah,
                            surah: snapshot.data![index],
                          ),
                        ),
                      );
                    },
                    child: MainCard(surah: snapshot.data![index]),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
