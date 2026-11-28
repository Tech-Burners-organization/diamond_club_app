import 'package:diamond_club/feature/inquiry/inquiry_controller.dart';
import 'package:diamond_club/feature/inquiry/widgets/inquiry_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddonsStep extends GetView<InquiryController> {
  const AddonsStep({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepHeading(
          title: 'Add-ons',
          subtitle:
          'Optional requests. Final availability will be confirmed by our team.',
        ),
        const FieldLabel('Need an additional room?'),
        Obx(
              () => YesNoToggle(
            value: c.additionalRoom.value,
            onChanged: (v) => c.additionalRoom.value = v,
          ),
        ),
        const SizedBox(height: 24),
        const FieldLabel('Interested in early arrival?'),
        Obx(
              () => YesNoToggle(
            value: c.earlyArrival.value,
            onChanged: (v) => c.earlyArrival.value = v,
          ),
        ),
      ],
    );
  }
}