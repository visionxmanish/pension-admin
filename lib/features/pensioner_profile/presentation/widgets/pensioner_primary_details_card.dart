import 'package:flutter/material.dart';
import 'package:pension_admin/common/widgets/modern_shadow_container.dart';
import 'package:pension_admin/core/constants/UI/normal_text.dart';

class PensionerPrimaryDetailsCard extends StatelessWidget {
  const PensionerPrimaryDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const ModernWhiteContainer(
      title: "Primary Details",
      child: Column(
        children: [
          // Personal Information
          Row(
            children: [
              NormalText("PERSONAL INFORMATION"),
              Column(children: [
              
            ],
          ),
            ],
          ),
        ],
      ),
    );
  }
}
