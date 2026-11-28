import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/widgets/asset_backdrop.dart';
import 'package:flutter/material.dart';

class InquiryStyle {
  InquiryStyle._();

  static const Color primary = Color(0xFF00539B);
  static const Color selectedBg = Color(0xFFE3EFFB);
  static const Color border = Color(0xFFE0E0E0);
  static const Color textDark = Color(0xFF1A1A1A);
  static const Color textGrey = Color(0xFF6B6B6B);
  static const Color hintColor = Color(0xFF9A9A9A);
  static const Color surface = Color(0xFFF6F6F6);

  static TextStyle text(
      double size, {
        FontWeight weight = FontWeight.w400,
        Color color = textDark,
        double? height,
      }) {
    return AppText.sans(
      size: size,
      weight: weight,
      color: color,
      height: height,
    );
  }

  static OutlineInputBorder outline(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color),
    );
  }
}

/// Step er title + subtitle
class StepHeading extends StatelessWidget {
  const StepHeading({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: InquiryStyle.text(24, weight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: InquiryStyle.text(14, color: InquiryStyle.textGrey),
          ),
        ],
      ),
    );
  }
}

/// Field label, required hole lal * dekhabe
class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key, this.required = false});

  final String text;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text.rich(
        TextSpan(
          text: text,
          style: InquiryStyle.text(14, weight: FontWeight.w600),
          children: [
            if (required)
              const TextSpan(
                text: ' *',
                style: TextStyle(color: Color(0xFFD32F2F)),
              ),
          ],
        ),
      ),
    );
  }
}

/// Ekta option box (Yes / No / chip)
class OptionBox extends StatelessWidget {
  const OptionBox({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? InquiryStyle.selectedBg : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? InquiryStyle.primary : InquiryStyle.border,
          ),
        ),
        child: Text(
          label,
          style: InquiryStyle.text(
            14,
            weight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? InquiryStyle.primary : InquiryStyle.textDark,
          ),
        ),
      ),
    );
  }
}

/// Yes / No toggle. value null hole kono ta-i selected na
class YesNoToggle extends StatelessWidget {
  const YesNoToggle({super.key, required this.value, required this.onChanged});

  final bool? value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OptionBox(
            label: 'Yes',
            selected: value == true,
            onTap: () => onChanged(true),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OptionBox(
            label: 'No',
            selected: value == false,
            onTap: () => onChanged(false),
          ),
        ),
      ],
    );
  }
}

/// 2 column option grid (single select)
class OptionGrid extends StatelessWidget {
  const OptionGrid({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final List<String> options;
  final String? selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 8) / 2;
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options
              .map(
                (option) => SizedBox(
              width: itemWidth,
              child: OptionBox(
                label: option,
                selected: selected == option,
                onTap: () => onSelected(option),
              ),
            ),
          )
              .toList(),
        );
      },
    );
  }
}

/// Adults / Children / Rooms er + - counter row
class CountStepper extends StatelessWidget {
  const CountStepper({
    super.key,
    required this.label,
    this.sublabel,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final String? sublabel;
  final int value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: InquiryStyle.text(14, weight: FontWeight.w600)),
                if (sublabel != null)
                  Text(
                    sublabel!,
                    style: InquiryStyle.text(12, color: InquiryStyle.hintColor),
                  ),
              ],
            ),
          ),
          _RoundButton(icon: Icons.remove, onTap: onMinus),
          SizedBox(
            width: 36,
            child: Center(
              child: Text(
                '$value',
                style: InquiryStyle.text(15, weight: FontWeight.w600),
              ),
            ),
          ),
          _RoundButton(icon: Icons.add, onTap: onPlus),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: InquiryStyle.border),
        ),
        child: Icon(icon, size: 16, color: InquiryStyle.textGrey),
      ),
    );
  }
}

/// Text field / textarea
class InquiryTextField extends StatelessWidget {
  const InquiryTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.keyboardType,
    this.maxLines = 1,
    this.textCapitalization = TextCapitalization.none,
  });

  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;
  final int maxLines;
  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      textCapitalization: textCapitalization,
      style: InquiryStyle.text(14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: InquiryStyle.text(14, color: InquiryStyle.hintColor),
        isDense: true,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: InquiryStyle.outline(InquiryStyle.border),
        enabledBorder: InquiryStyle.outline(InquiryStyle.border),
        focusedBorder: InquiryStyle.outline(InquiryStyle.primary),
      ),
    );
  }
}

/// Holiday / destination er image card
class ImageChoiceCard extends StatelessWidget {
  const ImageChoiceCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    this.footer,
    this.selected = false,
    required this.onTap,
  });

  final String image;
  final String title;
  final String subtitle;
  final String? footer;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? InquiryStyle.primary : Colors.transparent,
            width: 2.5,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AssetBackdrop(
                image: image,
                topOpacity: 0.1,
                bottomOpacity: 0.75,
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title.toUpperCase(),
                        style: AppText.serif(
                          size: 24,
                          weight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Text(subtitle, style: AppText.sans(size: 14)),
                      if (footer != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          '•  $footer',
                          style: AppText.sans(
                            size: 11,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}