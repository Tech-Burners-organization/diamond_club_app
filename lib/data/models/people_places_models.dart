class ScholarItem {
  final String name;
  final String summary; // list e dekhabe
  final String detail; // details card e dekhabe
  final String image; // khali hole placeholder avatar dekhabe
  final bool comingSoon;

  ScholarItem({
    required this.name,
    required this.summary,
    required this.detail,
    this.image = '',
    this.comingSoon = false,
  });
}

class AttractionItem {
  final String title;
  final String summary; // list e (ek line)
  final String detail; // details card e
  final String image;
  final String mapQuery; // Google Maps search er jonno

  AttractionItem({
    required this.title,
    required this.summary,
    required this.detail,
    required this.image,
    required this.mapQuery,
  });
}