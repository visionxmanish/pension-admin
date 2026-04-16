import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pension_admin/constants/route_constants.dart';
import 'package:pension_admin/core/constants/app_colors.dart';
import 'controller/add_pensioner_controller.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';

class AddPensionerScreen extends ConsumerStatefulWidget {
  const AddPensionerScreen({super.key});

  @override
  ConsumerState<AddPensionerScreen> createState() => _AddPensionerScreenState();
}

class _AddPensionerScreenState extends ConsumerState<AddPensionerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTopBar(context),
              const SizedBox(height: 32),
              _buildRegistrationHeader(),
              const SizedBox(height: 24),
              _buildFormSection(),
              const SizedBox(height: 32),
              // _buildCameraAccessHeader(),
              // const SizedBox(height: 24),
              // _buildPhotoCaptureSection(),
              const SizedBox(height: 24),
              _buildInfoBox(),
              const SizedBox(height: 48),
              _buildBottomActionsRow(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () => context.pop(),
          child: Row(
            children: const [
              Icon(Icons.arrow_back, color: AppColors.primaryBlue, size: 20),
              SizedBox(width: 8),
              Text(
                'Add New Pensioner',
                style: TextStyle(
                  color: AppColors.primaryBlue,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.orange.withValues(alpha: 0.2),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.orange.withValues(alpha: 0.4)),
          ),
          child: const Center(
            child: Icon(Icons.person, color: Colors.orange, size: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildRegistrationHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Registration Details',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: AppColors.primaryBlue,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Please ensure all administrative details\nmatch the official NRB records.",
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textGrey,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildFormSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextFieldLabel('STAFF CODE'),
          const SizedBox(height: 8),
          _buildTextField(
            controller: ref.watch(staffCodeProvider),
            hintText: 'NRB-000000',
            suffixIcon: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                width: 2,
                height: 2,
                decoration: const BoxDecoration(
                  color: Colors.redAccent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildTextFieldLabel('FULL NAME'),
          const SizedBox(height: 8),
          _buildTextField(
            controller: ref.watch(fullNameProvider),
            hintText: 'As per citizenship certificate',
          ),
          const SizedBox(height: 20),
          _buildTextFieldLabel('DATE OF BIRTH'),
          const SizedBox(height: 8),
          _buildTextField(
            controller: ref.watch(dobProvider),
            hintText: 'mm/dd/yyyy',
            suffixIcon: const Icon(
              Icons.calendar_today_outlined,
              color: AppColors.textGrey,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: AppColors.textGrey,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    Widget? suffixIcon,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          color: AppColors.textLightGrey,
          fontSize: 14,
        ),
        filled: true,
        fillColor: AppColors.inputBackground,
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
      ),
    );
  }

  // Widget _buildCameraAccessHeader() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const Text(
  //         'Camera Access',
  //         style: TextStyle(
  //           fontSize: 20,
  //           fontWeight: FontWeight.w900,
  //           color: AppColors.primaryBlue,
  //           letterSpacing: -0.5,
  //         ),
  //       ),
  //       const SizedBox(height: 8),
  //       Text(
  //         "We need access to your camera to capture a photo of the pensioner.",
  //         style: TextStyle(
  //           fontSize: 14,
  //           color: AppColors.textGrey,
  //           height: 1.4,
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // Widget _buildPhotoCaptureSection() {
  //   return Container(
  //     padding: const EdgeInsets.all(16),
  //     decoration: BoxDecoration(
  //       color: const Color(0xFFEBECEF), // Light grey matching inputBackground
  //       borderRadius: BorderRadius.circular(20),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.stretch,
  //       children: [
  //         // Simulated image preview area
  //         SizedBox(height: 50, child: Icon(Icons.camera_alt_rounded)),
  //         Center(
  //           child: Text(
  //             "Enable Camera Access",
  //             style: TextStyle(
  //               fontSize: 16,
  //               fontWeight: FontWeight.bold,
  //               color: AppColors.primaryBlue,
  //             ),
  //           ),
  //         ),
  //         Center(
  //           child: Text(
  //             "We need access to your camera to capture a photo of the pensioner.",
  //             textAlign: TextAlign.center,
  //             style: TextStyle(
  //               fontSize: 12,
  //               color: AppColors.textGrey,
  //               height: 1.4,
  //             ),
  //           ),
  //         ),

  //         const SizedBox(height: 16),
  //         ElevatedButton.icon(
  //           onPressed: () {},
  //           icon: const Icon(
  //             Icons.camera_alt_outlined,
  //             color: Colors.white,
  //             size: 18,
  //           ),

  //           label: const Text(
  //             'Allow Camera Access',
  //             style: TextStyle(
  //               fontSize: 14,
  //               fontWeight: FontWeight.bold,
  //               color: Colors.white,
  //             ),
  //           ),
  //           style: ElevatedButton.styleFrom(
  //             backgroundColor: AppColors.primaryBlue,
  //             padding: const EdgeInsets.symmetric(vertical: 8),
  //             shape: RoundedRectangleBorder(
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             elevation: 0,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildInfoBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFDECEA), // Light peach/pink background
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFF8B4513), // Dark brown/orange
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.privacy_tip, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Secure Biometric Storage',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B4513),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Images are encrypted and stored in\ncompliance with banking regulations.',
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFF8B4513),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActionsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ElevatedButton(
          onPressed: () {
            // Navigate to the addFace screen when staffcode and fullname are not empty
            if (ref.read(staffCodeProvider).text.isNotEmpty &&
                ref.read(fullNameProvider).text.isNotEmpty) {
              context.push(RoutePaths.addFace);
            } else {
              // Show toast
              showToast(
                "Please fill in all the fields",
                context: context,
                position: StyledToastPosition.bottom,
                animation: StyledToastAnimation.fade,
                backgroundColor: Colors.red,

                borderRadius: BorderRadius.circular(12),

                textStyle: const TextStyle(
                  fontSize: 16,
                  color: AppColors.background,
                ),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                'Capture Photo',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.chevron_right, color: Colors.white, size: 18),
            ],
          ),
        ),
      ],
    );
  }

  // Global dashboard bottom nav used
}
