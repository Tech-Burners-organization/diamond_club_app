import 'package:diamond_club/feature/inquiry/inquiry_controller.dart';
import 'package:diamond_club/feature/inquiry/widgets/inquiry_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactStep extends GetView<InquiryController> {
  const ContactStep({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepHeading(
          title: 'Contact details',
          subtitle: 'How should we reach you?',
        ),
        const FieldLabel('First Name', required: true),
        InquiryTextField(
          controller: c.firstNameCtrl,
          hint: 'Enter first name',
          textCapitalization: TextCapitalization.words,
        ),
        const SizedBox(height: 16),
        const FieldLabel('Last Name', required: true),
        InquiryTextField(
          controller: c.lastNameCtrl,
          hint: 'Enter last name',
          textCapitalization: TextCapitalization.words,
        ),
        const SizedBox(height: 16),
        const FieldLabel('Email', required: true),
        InquiryTextField(
          controller: c.emailCtrl,
          hint: 'name@example.com',
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 16),
        const FieldLabel('Phone Number', required: true),
        Row(
          children: [
            // TODO: Figma r moto flag icon add korbo
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                border: Border.all(color: InquiryStyle.border),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Obx(
                    () => DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: c.phoneCode.value,
                    style: InquiryStyle.text(14),
                    items: InquiryController.phoneCodes
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) c.phoneCode.value = v;
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: InquiryTextField(
                controller: c.phoneCtrl,
                hint: 'Enter your phone number',
                keyboardType: TextInputType.phone,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const FieldLabel('Country', required: true),
        DropdownMenu<String>(
          expandedInsets: EdgeInsets.zero,
          enableFilter: true,
          requestFocusOnTap: true,
          hintText: 'Type to search countries',
          initialSelection: c.country.value,
          textStyle: InquiryStyle.text(14),
          inputDecorationTheme: InputDecorationTheme(
            isDense: true,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            hintStyle: InquiryStyle.text(14, color: InquiryStyle.hintColor),
            border: InquiryStyle.outline(InquiryStyle.border),
            enabledBorder: InquiryStyle.outline(InquiryStyle.border),
            focusedBorder: InquiryStyle.outline(InquiryStyle.primary),
          ),
          dropdownMenuEntries: InquiryController.countries
              .map((e) => DropdownMenuEntry<String>(value: e, label: e))
              .toList(),
          onSelected: (value) => c.country.value = value,
        ),
        const SizedBox(height: 16),
        const FieldLabel('State / Region', required: true),
        InquiryTextField(
          controller: c.stateCtrl,
          hint: 'Enter your state/region',
          textCapitalization: TextCapitalization.words,
        ),
      ],
    );
  }
}