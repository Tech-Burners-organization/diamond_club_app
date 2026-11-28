class DestinationModel {
  final String name;
  final String description;
  final String dates;
  final String image;

  DestinationModel({
    required this.name,
    required this.description,
    required this.dates,
    required this.image,
  });
}

class HolidayModel {
  final String name; 
  final String fullName;
  final String image;
  final List<DestinationModel> destinations;

  HolidayModel({
    required this.name,
    required this.fullName,
    required this.image,
    required this.destinations,
  });
}