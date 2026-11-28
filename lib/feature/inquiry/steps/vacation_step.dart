import 'package:diamond_club/feature/inquiry/inquiry_controller.dart';
import 'package:diamond_club/feature/inquiry/widgets/inquiry_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VacationStep extends GetView<InquiryController> {
  const VacationStep({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepHeading(
          title: 'Choose your vacation',
          subtitle: "Pick the holiday and destination you're interested in",
        ),
        Obx(() {
          final holiday = c.selectedHoliday.value;
          final selected = c.selectedDestination.value;

          if (holiday == null) {
            return Column(
              children: c.holidays.map((h) {
                final count = h.destinations.length;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ImageChoiceCard(
                    image: h.image,
                    title: h.name,
                    subtitle: '$count destination${count == 1 ? '' : 's'}',
                    onTap: () => c.selectHoliday(h),
                  ),
                );
              }).toList(),
            );
          }

          return Column(
            children: holiday.destinations.map((d) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ImageChoiceCard(
                  image: d.image,
                  title: d.name,
                  subtitle: d.description,
                  footer: d.dates,
                  selected: selected == d,
                  onTap: () => c.selectDestination(d),
                ),
              );
            }).toList(),
          );
        }),
      ],
    );
  }
}