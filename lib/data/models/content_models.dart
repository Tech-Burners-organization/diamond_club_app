/// Explore screen er card tap korle kothay jabe
enum ServiceTarget { none, passoverEvents, casaNizuc, weddings }

class ServiceModel {
  final String title;
  final String subtitle;
  final String image;
  final bool showLogo;
  final bool leftAligned;
  final bool bottomCentered;
  final bool bottomGradientOnly;
  final ServiceTarget target;

  ServiceModel({
    required this.title,
    required this.subtitle,
    required this.image,
    this.showLogo = false,
    this.leftAligned = false,
    this.bottomCentered = false,
    this.bottomGradientOnly = false,
    this.target = ServiceTarget.none,
  });
}

class ProgramModel {
  final String title;
  final String subtitle;
  final String location;
  final String image;

  ProgramModel({
    required this.title,
    required this.subtitle,
    required this.location,
    required this.image,
  });
}