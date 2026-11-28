class GallerySection {
  final String tab; // tab er label
  final String title; // section heading
  final List<String> images;

  GallerySection({
    required this.tab,
    required this.title,
    required this.images,
  });
}

class GalleryPhoto {
  final int sectionIndex;
  final String image;

  GalleryPhoto({required this.sectionIndex, required this.image});
}