import 'package:flutter/material.dart';
import 'package:pension_admin/core/constants/UI/normal_text.dart';
import 'package:pension_admin/core/constants/app_colors.dart';

class ModernWhiteContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final String? title;
  const ModernWhiteContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (title != null)
          NormalText(
            title!,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryBlue,
            fontSize: kDefaultFontSize + 4,
          ),
        Padding(
          padding: padding,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1E3A8A).withValues(alpha: 0.02),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: const Color(0xFF1E3A8A).withValues(alpha: 0.08),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 16,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ],
    );
  }
}

class EditButton extends StatelessWidget {
  const EditButton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class PensionerPhoto extends StatelessWidget {
  const PensionerPhoto({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class PersonalDetailsGrid extends StatelessWidget {
  const PersonalDetailsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
