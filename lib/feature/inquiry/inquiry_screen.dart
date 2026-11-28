import 'package:diamond_club/feature/inquiry/inquiry_controller.dart';
import 'package:diamond_club/feature/inquiry/steps/about_you_step.dart';
import 'package:diamond_club/feature/inquiry/steps/addons_step.dart';
import 'package:diamond_club/feature/inquiry/steps/contact_step.dart';
import 'package:diamond_club/feature/inquiry/steps/review_step.dart';
import 'package:diamond_club/feature/inquiry/steps/trip_step.dart';
import 'package:diamond_club/feature/inquiry/steps/vacation_step.dart';
import 'package:diamond_club/feature/inquiry/widgets/inquiry_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class InquiryScreen extends GetView<InquiryController> {
  const InquiryScreen({super.key});

  Widget _stepFor(int step) {
    switch (step) {
      case 0:
        return const VacationStep();
      case 1:
        return const TripStep();
      case 2:
        return const AddonsStep();
      case 3:
        return const AboutYouStep();
      case 4:
        return const ContactStep();
      default:
        return const ReviewStep();
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) c.onBack();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                _Header(onBack: c.onBack),
                Expanded(
                  child: Obx(() {
                    final step = c.step.value;
                    return SingleChildScrollView(
                      key: ValueKey(step),
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                      child: _stepFor(step),
                    );
                  }),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                  child: Obx(() {
                    final isReview = c.step.value == InquiryController.reviewStep;
                    final loading = c.isSubmitting.value;
                    final enabled = c.canContinue && !loading;

                    return SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: enabled ? c.onContinue : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: InquiryStyle.primary,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor:
                          InquiryStyle.primary.withValues(alpha: 0.35),
                          disabledForegroundColor: Colors.white,
                          elevation: 0,
                          shape: const StadiumBorder(),
                        ),
                        child: loading
                            ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                            : Text(
                          isReview ? 'Submit' : 'Continue',
                          style: InquiryStyle.text(
                            14,
                            weight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onBack,
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Color(0xFF6B6B6B),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.chevron_left, color: Colors.white),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF6B6B6B),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Inquire',
              style: InquiryStyle.text(
                16,
                weight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}