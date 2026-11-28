import 'package:get/get.dart';

class HomeController extends GetxController {
  // Static/dummy data — API integrate hole ei sob replace hobe
  final RxString userName = 'Evelyn'.obs;
  final RxString poolName = 'Main Residence Pool'.obs;
  final RxString poolAddress = 'Calle de Alcalá 125, 28009 Madrid, Spain'.obs;

  final RxDouble ph = 7.3.obs;
  final RxDouble chlorine = 7.4.obs;
  final RxInt alkalinity = 105.obs;
  final RxDouble temperature = 24.0.obs;

  final RxString maintenanceDate = '24'.obs;
  final RxString maintenanceMonth = 'SEP'.obs;
  final RxString maintenanceTime = '10:00 – 12:00'.obs;
  final RxString maintenanceTechnician = 'Carlos Martínez'.obs;

  final RxDouble balanceDue = 85.00.obs;
  final RxString balanceDueDate = '25 May 2026'.obs;

  final RxList<Map<String, String>> recentActivity = <Map<String, String>>[
    {
      'day': '17',
      'month': 'May',
      'title': 'Main Residence Pool',
      'subtitle': 'Carlos Martínez · Water Optimal',
    },
    {
      'day': '17',
      'month': 'May',
      'title': 'Main Residence Pool',
      'subtitle': 'Carlos Martínez · Water Optimal',
    },
    {
      'day': '17',
      'month': 'May',
      'title': 'Main Residence Pool',
      'subtitle': 'Carlos Martínez · Water Optimal',
    },
  ].obs;
}