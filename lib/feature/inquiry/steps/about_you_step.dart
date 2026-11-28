import 'package:diamond_club/feature/inquiry/inquiry_controller.dart';
import 'package:diamond_club/feature/inquiry/widgets/inquiry_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutYouStep extends GetView<InquiryController> {
  const AboutYouStep({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepHeading(
          title: 'About you',
          subtitle: 'A few short questions so we can serve you better',
        ),
        const FieldLabel(
          'Have you joined any of our programs before?',
          required: true,
        ),
        Obx(
              () => YesNoToggle(
            value: c.joinedBefore.value,
            onChanged: (v) => c.joinedBefore.value = v,
          ),
        ),
        Obx(() {
          if (c.joinedBefore.value != true) return const SizedBox.shrink();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const FieldLabel('Which year(s) and program(s)?', required: true),
              InquiryTextField(
                controller: c.programsCtrl,
                hint: 'Write your message...',
                maxLines: 5,
                textCapitalization: TextCapitalization.sentences,
              ),
            ],
          );
        }),
        const SizedBox(height: 24),
        const FieldLabel('Would you like a callback?', required: true),
        Obx(
              () => YesNoToggle(
            value: c.wantsCallback.value,
            onChanged: (v) => c.wantsCallback.value = v,
          ),
        ),
        const SizedBox(height: 24),
        const FieldLabel('Where did you hear about us?', required: true),
        Obx(
              () => OptionGrid(
            options: InquiryController.hearAboutOptions,
            selected: c.hearAbout.value,
            onSelected: (v) => c.hearAbout.value = v,
          ),
        ),
        const SizedBox(height: 24),
        const FieldLabel('Community / family style'),
        Obx(
              () => OptionGrid(
            options: InquiryController.communityOptions,
            selected: c.community.value,
            onSelected: (v) => c.community.value = v,
          ),
        ),
      ],
    );
  }
}