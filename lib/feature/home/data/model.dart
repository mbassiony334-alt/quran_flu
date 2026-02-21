class AyahModel {
  final int number;
  final String text;
  final int numberInSurah;
  final int juz;
  final dynamic sajda;
  AyahModel({
    required this.number,
    required this.text,
    required this.numberInSurah,
    required this.juz,
    required this.sajda,
  });

  factory AyahModel.fromJson(Map<String, dynamic> json) {
    return AyahModel(
      number: json['number'],
      text: json['text'],
      numberInSurah: json['numberInSurah'],
      juz: json['juz'],
      sajda: json['sajda'],
    );
  }
}

class ModelSurahs {
  final int number;
  final String name;
  final String englishName;
  final List<AyahModel> ayah;
  ModelSurahs({
    required this.number,
    required this.name,
    required this.englishName,
    required this.ayah,
  });
  factory ModelSurahs.fromJson(Map<String, dynamic> json) {
    List ayahModels = json['ayahs'];
    return ModelSurahs(
      number: json['number'],
      name: json['name'],
      englishName: json['englishName'],
      ayah: ayahModels.map((e) => AyahModel.fromJson(e)).toList(),
    );
  }
}
