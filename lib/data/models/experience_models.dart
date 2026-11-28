class EntertainmentItem {
  final String title;
  final String summary; // list e dekhabe
  final String detail; // details card e dekhabe
  final String image;

  EntertainmentItem({
    required this.title,
    required this.summary,
    required this.detail,
    required this.image,
  });
}

class TextBlock {
  final String? heading;
  final String text;

  const TextBlock({this.heading, required this.text});
}

class KidsProgramItem {
  final String title; // list e
  final String summary; // list e
  final String detailTitle; // details screen e
  final String detailSummary;
  final List<String> images;
  final String? bodyTitle;
  final List<TextBlock> body;

  KidsProgramItem({
    required this.title,
    required this.summary,
    required this.detailTitle,
    required this.detailSummary,
    required this.images,
    this.bodyTitle,
    this.body = const [],
  });

  String get thumbnail => images.first;
}