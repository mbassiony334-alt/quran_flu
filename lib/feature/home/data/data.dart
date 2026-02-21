import 'package:dio/dio.dart';
import 'package:quran/feature/home/data/model.dart';

Dio dio = Dio();
Future<List<ModelSurahs>> getdata() async {
  var response = await dio.get("https://api.alquran.cloud/v1/quran");
  List allSurahs = response.data["data"]["surahs"];
  List<ModelSurahs> surahs = allSurahs
      .map((e) => ModelSurahs.fromJson(e))
      .toList();
  return surahs;
}
