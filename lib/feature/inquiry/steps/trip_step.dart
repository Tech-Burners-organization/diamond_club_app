import 'package:diamond_club/feature/inquiry/inquiry_controller.dart';
import 'package:diamond_club/feature/inquiry/widgets/inquiry_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TripStep extends GetView<InquiryController> {
  const TripStep({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepHeading(
          title: 'Your trip',
          subtitle: 'Pick a vacation and tell us about your group',
        ),
        const FieldLabel('Group size & rooms', required: true),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            border: Border.all(color: InquiryStyle.border),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Obx(
                () => Column(
              children: [
                CountStepper(
                  label: 'Adults',
                  sublabel: 'Age 18+',
                  value: c.adults.value,
                  onMinus: () => c.changeAdults(-1),
                  onPlus: () => c.changeAdults(1),
                ),
                const Divider(height: 1, color: InquiryStyle.border),
                CountStepper(
                  label: 'Children',
                  sublabel: 'Age 0–17',
                  value: c.childCount.value,
                  onMinus: () => c.changeChildren(-1),
                  onPlus: () => c.changeChildren(1),
                ),
                const Divider(height: 1, color: InquiryStyle.border),
                CountStepper(
                  label: 'Rooms',
                  value: c.rooms.value,
                  onMinus: () => c.changeRooms(-1),
                  onPlus: () => c.changeRooms(1),
                ),
              ],
            ),
          ),
        ),
        Obx(() {
          final count = c.childCount.value;
          if (count == 0) return const SizedBox.shrink();

          final ages = c.childAges.toList();

          return Container(
            width: double.infinity,
            margin: const EdgeInsets.only(top: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: InquiryStyle.border),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Child ages',
                  style: InquiryStyle.text(14, weight: FontWeight.w600),
                ),
                for (int i = 0; i < count && i < ages.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Child ${i + 1}',
                          style: InquiryStyle.text(
                            12,
                            color: InquiryStyle.primary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: InquiryStyle.border),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              isExpanded: true,
                              value: ages[i],
                              icon: const Icon(Icons.keyboard_arrow_down),
                              style: InquiryStyle.text(14),
                              items: List.generate(
                                18,
                                    (age) => DropdownMenuItem<int>(
                                  value: age,
                                  child: Text(age == 0 ? 'Under 1' : '$age'),
                                ),
                              ),
                              onChanged: (value) {
                                if (value != null) c.setChildAge(i, value);
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        }),
        const SizedBox(height: 10),
        Text(
          'Adults must be at least 1. Per child age 0 means under 1.',
          style: InquiryStyle.text(12, color: InquiryStyle.primary),
        ),
        const SizedBox(height: 24),
        const FieldLabel('Would you like connecting rooms (with adjoining doors)?'),
        Obx(
              () => YesNoToggle(
            value: c.connectingRooms.value,
            onChanged: (v) => c.connectingRooms.value = v,
          ),
        ),
      ],
    );
  }
}