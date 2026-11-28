class ScheduleRow {
  final String days;
  final String hours;
  final bool closed;

  const ScheduleRow({
    required this.days,
    required this.hours,
    this.closed = false,
  });
}

class RestaurantModel {
  final String name;
  final String cuisine;
  final String about;
  final List<String> images;
  final List<ScheduleRow> schedule;
  final String dressCode;

  /// false hole Dining list e cuisine subtitle dekhabe na (Waldorf, Park Hyatt)
  final bool showCuisineInList;

  RestaurantModel({
    required this.name,
    required this.cuisine,
    required this.about,
    required this.images,
    required this.schedule,
    required this.dressCode,
    this.showCuisineInList = true,
  });

  String get thumbnail => images.first;
}