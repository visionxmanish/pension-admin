// --- Modular Components ---
import 'package:flutter/material.dart';
import 'package:pension_admin/common/models/pensioner_detail_model.dart';
import 'package:pension_admin/core/constants/UI/normal_text.dart';
import 'package:pension_admin/core/constants/app_colors.dart';

class PensionerInfoCard extends StatelessWidget {
  final PensionerDetailModel pensioner;
  final VoidCallback onEdit;

  const PensionerInfoCard({
    super.key,
    required this.pensioner,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryBlue.withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.white,
                    child: Text(
                      pensioner.name.isNotEmpty
                          ? pensioner.name[0].toUpperCase()
                          : 'P',
                      style: const TextStyle(
                        color: AppColors.primaryBlue,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pensioner.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Pension ID: ${pensioner.pensionId}',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: pensioner.isActive
                                ? AppColors.lightSuccessColor
                                : AppColors.lightErrorColor,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: pensioner.isActive
                                  ? Colors.transparent
                                  : AppColors.errorBorderColor,
                            ),
                          ),
                          child: Text(
                            pensioner.isActive ? 'ACTIVE' : 'INACTIVE',
                            style: TextStyle(
                              color: pensioner.isActive
                                  ? AppColors.successTextColor
                                  : AppColors.errorTextColor,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: onEdit,
                    icon: Icon(
                      Icons.edit_outlined,
                      color: AppColors.editIconColor,
                    ),
                    tooltip: 'Edit Pensioner Details',
                  ),
                ],
              ),
              SizedBox(height: 16),
              Divider(
                thickness: 0.4,
                color: AppColors.editIconColor.withValues(alpha: 0.3),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NormalText(
                        "ACCOUNT TYPE",
                        color: AppColors.lightBlueTextColor,
                      ),
                      NormalText("Savings"),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NormalText("OFFICE", color: AppColors.lightBlueTextColor),
                      NormalText("Baluwatar HQ"),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      NormalText(
                        "LAST ACTIVE DATE",
                        color: AppColors.lightBlueTextColor,
                      ),
                      NormalText("2025-01-01"),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),

        // Rounded circular with white color with opacity of 5% to top right
        Positioned(
          top: -50,
          right: -50,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(100),
            ),
          ),
        ),
        // Rounded circular with white color with opacity of 5% to bottom left
        Positioned(
          bottom: -50,
          left: -50,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(100),
            ),
          ),
        ),
      ],
    );
  }
}
