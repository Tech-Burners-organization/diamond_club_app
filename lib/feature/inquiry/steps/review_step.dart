import 'package:diamond_club/feature/inquiry/inquiry_controller.dart';
import 'package:diamond_club/feature/inquiry/widgets/inquiry_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReviewStep extends GetView<InquiryController> {
  const ReviewStep({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final holiday = c.selectedHoliday.value;
    final destination = c.selectedDestination.value;

    final rows = <MapEntry<String, String>>[
      MapEntry('Group size & rooms', c.groupSummary),
      MapEntry('Rooms (derived)', '${c.rooms.value}'),
      MapEntry(
        'Have you joined any of our programs before?',
        c.yesNo(c.joinedBefore.value),
      ),
      MapEntry('Would you like a callback?', c.yesNo(c.wantsCallback.value)),
      MapEntry('Where did you hear about us?', c.hearAbout.value ?? '-'),
      MapEntry(
        'Primary phone',
        '${c.phoneCode.value} ${c.phoneCtrl.text.trim()}',
      ),
      MapEntry('First name', c.firstNameCtrl.text.trim()),
      MapEntry('Last name', c.lastNameCtrl.text.trim()),
      MapEntry('Email', c.emailCtrl.text.trim()),
      MapEntry('State / Region', c.stateCtrl.text.trim()),
      MapEntry('Country', c.country.value ?? '-'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepHeading(
          title: 'Review your inquiry',
          subtitle: 'Please check your details before submitting.',
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: InquiryStyle.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'YOUR SELECTED VACATION',
                style: InquiryStyle.text(
                  10,
                  weight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${holiday?.fullName ?? ''} at ${destination?.name ?? ''}',
                style: InquiryStyle.text(
                  18,
                  weight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _CardInfo(
                      label: 'DESTINATION',
                      value: destination?.name ?? '-',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _CardInfo(
                      label: 'DATES',
                      value: destination?.dates ?? '-',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (int i = 0; i < rows.length; i++) ...[
          _SummaryRow(label: rows[i].key, value: rows[i].value),
          if (i != rows.length - 1)
            const Divider(height: 1, color: InquiryStyle.border),
        ],
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: InquiryStyle.surface,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text.rich(
            TextSpan(
              text:
              'By submitting, you consent to be contacted regarding your vacation inquiry. ',
              style: InquiryStyle.text(
                12,
                color: InquiryStyle.textGrey,
                height: 1.4,
              ),
              children: [
                TextSpan(
                  text: '(Royal Passover Inquiry)',
                  style: InquiryStyle.text(
                    12,
                    color: InquiryStyle.primary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CardInfo extends StatelessWidget {
  const _CardInfo({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: InquiryStyle.text(
            9,
            weight: FontWeight.w600,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: InquiryStyle.text(
            13,
            weight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Text(
              label,
              style: InquiryStyle.text(13, color: InquiryStyle.textGrey),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 5,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: InquiryStyle.text(13, weight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}