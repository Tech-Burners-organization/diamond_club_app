import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/inquiry_models.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InquiryController extends GetxController {
  static const int reviewStep = 5;

  static const List<String> hearAboutOptions = [
    'Google Search',
    'Instagram',
    'Facebook',
    'Passover Listings',
    'Totally Jewish Travel',
    'Email Blast',
    'Newspaper',
    'Returning Customer',
    'Other',
  ];

  static const List<String> communityOptions = [
    'Sephardi',
    'Ashkenazi',
    'Chabad',
    'Modern Orthodox',
    'Yeshivish',
    'Chassidish',
    'Other',
  ];

  static const List<String> phoneCodes = [
    '+1',
    '+44',
    '+52',
    '+972',
    '+61',
    '+33',
    '+880',
  ];

  // TODO: full country list (ba country_picker package) pore boshabo
  static const List<String> countries = [
    'United States',
    'Canada',
    'Mexico',
    'United Kingdom',
    'Israel',
    'Australia',
    'France',
    'Germany',
    'Switzerland',
    'Belgium',
    'Brazil',
    'Argentina',
    'Panama',
    'South Africa',
    'Bangladesh',
  ];

  // ---------------- Flow ----------------
  final RxInt step = 0.obs;
  final RxBool isSubmitting = false.obs;
  final RxInt _tick = 0.obs; // text field change hole button refresh korar jonno

  // ---------------- Step 0: Vacation ----------------
  // TODO: API theke ashbe. Ekhon placeholder data.
  final List<HolidayModel> holidays = [
    HolidayModel(
      name: 'Passover',
      fullName: 'Passover 2027',
      image: ImagesLink.servicePassover,
      destinations: [
        DestinationModel(
          name: 'SLS Playa Mujeres, Mexico',
          description: 'A premium Passover program in Cancun.',
          dates: 'April-20-2027 - May-02-2027',
          image: ImagesLink.sls,
        ),
      ],
    ),
    HolidayModel(
      name: 'Sukkot',
      fullName: 'Sukkot 2026',
      image: ImagesLink.sukkot,
      destinations: [
        DestinationModel(
          name: 'Cancun',
          description: 'A luxury Sukkot getaway in Cancun.',
          dates: 'September-25-2026 - October-05-2026',
          image: ImagesLink.cancun,
        ),
        DestinationModel(
          name: 'Jerusalem (Meals Only)',
          description: 'A meaningful Sukkot program in Jerusalem.',
          dates: 'September-25-2026 - October-05-2026',
          image: ImagesLink.jerusalem,
        ),
      ],
    ),
  ];

  final Rxn<HolidayModel> selectedHoliday = Rxn<HolidayModel>();
  final Rxn<DestinationModel> selectedDestination = Rxn<DestinationModel>();

  // ---------------- Step 1: Trip ----------------
  final RxInt adults = 2.obs;
  final RxInt childCount = 0.obs;
  final RxInt rooms = 1.obs;
  final RxList<int> childAges = <int>[].obs; // 0 = Under 1
  final RxBool connectingRooms = false.obs;

  // ---------------- Step 2: Add-ons ----------------
  final RxBool additionalRoom = false.obs;
  final RxBool earlyArrival = false.obs;

  // ---------------- Step 3: About you ----------------
  final RxnBool joinedBefore = RxnBool();
  final TextEditingController programsCtrl = TextEditingController();
  final RxnBool wantsCallback = RxnBool();
  final RxnString hearAbout = RxnString();
  final RxnString community = RxnString();

  // ---------------- Step 4: Contact ----------------
  final TextEditingController firstNameCtrl = TextEditingController();
  final TextEditingController lastNameCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController stateCtrl = TextEditingController();
  final RxString phoneCode = '+1'.obs;
  final RxnString country = RxnString();

  @override
  void onInit() {
    super.onInit();
    for (final ctrl in [
      programsCtrl,
      firstNameCtrl,
      lastNameCtrl,
      emailCtrl,
      phoneCtrl,
      stateCtrl,
    ]) {
      ctrl.addListener(_bump);
    }
  }

  @override
  void onClose() {
    programsCtrl.dispose();
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    stateCtrl.dispose();
    super.onClose();
  }

  void _bump() => _tick.value++;

  // ---------------- Validation ----------------
  bool get canContinue {
    final _ = _tick.value; // text change e Obx refresh korar jonno
    switch (step.value) {
      case 0:
        return selectedDestination.value != null;
      case 1:
        return adults.value >= 1;
      case 2:
        return true;
      case 3:
        if (joinedBefore.value == null ||
            wantsCallback.value == null ||
            hearAbout.value == null) {
          return false;
        }
        if (joinedBefore.value == true && programsCtrl.text.trim().isEmpty) {
          return false;
        }
        return true;
      case 4:
        return firstNameCtrl.text.trim().isNotEmpty &&
            lastNameCtrl.text.trim().isNotEmpty &&
            GetUtils.isEmail(emailCtrl.text.trim()) &&
            phoneCtrl.text.trim().length >= 6 &&
            country.value != null &&
            stateCtrl.text.trim().isNotEmpty;
      default:
        return true;
    }
  }

  // ---------------- Navigation ----------------
  void onBack() {
    if (step.value > 0) {
      step.value--;
      return;
    }
    if (selectedHoliday.value != null) {
      selectedHoliday.value = null;
      selectedDestination.value = null;
      return;
    }
    Get.back();
  }

  void onContinue() {
    if (!canContinue) return;
    if (step.value == reviewStep) {
      submit();
    } else {
      step.value++;
    }
  }

  // ---------------- Step actions ----------------
  void selectHoliday(HolidayModel holiday) {
    selectedHoliday.value = holiday;
    selectedDestination.value = null;
  }

  void selectDestination(DestinationModel destination) {
    selectedDestination.value = destination;
  }

  void changeAdults(int delta) =>
      adults.value = (adults.value + delta).clamp(1, 20).toInt();

  void changeRooms(int delta) =>
      rooms.value = (rooms.value + delta).clamp(1, 10).toInt();

  void changeChildren(int delta) {
    final value = (childCount.value + delta).clamp(0, 10).toInt();
    childCount.value = value;
    while (childAges.length < value) {
      childAges.add(0);
    }
    while (childAges.length > value) {
      childAges.removeLast();
    }
  }

  void setChildAge(int index, int age) => childAges[index] = age;

  // ---------------- Review helpers ----------------
  String yesNo(bool? value) => value == null ? '-' : (value ? 'Yes' : 'No');

  String get groupSummary {
    final a = adults.value;
    final k = childCount.value;
    final r = rooms.value;
    return '$a adult${a == 1 ? '' : 's'} · $k ${k == 1 ? 'child' : 'children'} · $r room${r == 1 ? '' : 's'}';
  }

  Map<String, dynamic> toPayload() {
    return {
      'holiday': selectedHoliday.value?.fullName,
      'destination': selectedDestination.value?.name,
      'dates': selectedDestination.value?.dates,
      'adults': adults.value,
      'children': childCount.value,
      'childAges': childAges.toList(),
      'rooms': rooms.value,
      'connectingRooms': connectingRooms.value,
      'additionalRoom': additionalRoom.value,
      'earlyArrival': earlyArrival.value,
      'joinedBefore': joinedBefore.value,
      'previousPrograms': programsCtrl.text.trim(),
      'wantsCallback': wantsCallback.value,
      'hearAbout': hearAbout.value,
      'community': community.value,
      'firstName': firstNameCtrl.text.trim(),
      'lastName': lastNameCtrl.text.trim(),
      'email': emailCtrl.text.trim(),
      'phone': '${phoneCode.value} ${phoneCtrl.text.trim()}',
      'country': country.value,
      'state': stateCtrl.text.trim(),
    };
  }

  Future<void> submit() async {
    if (isSubmitting.value) return;
    isSubmitting.value = true;
    try {
      final payload = toPayload();
      debugPrint('Inquiry payload: $payload');

      // TODO: ApiService diye backend e POST korbo
      await Future.delayed(const Duration(milliseconds: 800));

      Get.back();
      Get.snackbar('Thank you', 'Your inquiry has been submitted.');
    } finally {
      isSubmitting.value = false;
    }
  }
}