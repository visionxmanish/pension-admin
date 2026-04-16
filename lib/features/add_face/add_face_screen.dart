import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pension_admin/core/constants/app_colors.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:pension_admin/features/add_pensioner/controller/add_pensioner_controller.dart';
import 'controller/add_face_controller.dart';

class AddNewFaceScreen extends ConsumerWidget {
  const AddNewFaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addFaceControllerProvider);
    final notifier = ref.read(addFaceControllerProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            _buildStepIndicator(notifier),
            const SizedBox(height: 16),
            Expanded(child: _buildCameraCard(context, state, notifier)),
            const SizedBox(height: 24),
            _buildBottomActionsRow(context, ref, state, notifier),
            const SizedBox(height: 24),
            _buildFooterText(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.arrow_back,
                  color: AppColors.primaryBlue,
                  size: 24,
                ),
              ),
              SizedBox(width: 8),
              Text(
                'Capture Face',
                style: TextStyle(
                  color: AppColors.primaryBlue,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(AddFaceController notifier) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                children: [
                  Text(
                    'System Status: Good  ',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: AppColors.systemOnlineColor,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppColors.systemOnlineColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),

              const SizedBox(width: 8),
              // Flip camera icon
              IconButton(
                onPressed: () {
                  notifier.flipCamera();
                },
                icon: Icon(Icons.flip_camera_ios),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCameraCard(
    BuildContext context,
    AddFaceState state,
    AddFaceController notifier,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Internal Content
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: _buildCamera(state),
              ),
            ),

            // Target Overlay
            if (state.capturedImagePath == null)
              Positioned.fill(
                child: CustomPaint(
                  painter: _FaceTargetPainter(
                    isFaceDetected: state.isFaceDetected,
                  ),
                ),
              ),

            // Status Indicator overlay
            if (state.capturedImagePath == null)
              Positioned(
                bottom: 32,
                left: 24,
                right: 24,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            state.isFaceDetected
                                ? 'Face detected '
                                : 'Face not detected ',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryBlue,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        state.isFaceDetected
                            ? 'Capture photo....'
                            : 'Waiting for face...',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCamera(AddFaceState state) {
    if (state.capturedImagePath != null) {
      return Image.file(File(state.capturedImagePath!), fit: BoxFit.cover);
    }

    if (state.isInitialized && state.cameraController != null) {
      return FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: state.cameraController!.value.previewSize!.height,
          height: state.cameraController!.value.previewSize!.width,
          child: CameraPreview(state.cameraController!),
        ),
      );
    }

    return const Center(
      child: CircularProgressIndicator(color: AppColors.primaryBlue),
    );
  }

  Widget _buildBottomActionsRow(
    BuildContext context,
    WidgetRef ref,
    AddFaceState state,
    AddFaceController notifier,
  ) {
    if (state.capturedImagePath != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => notifier.retake(),
                icon: const Icon(Icons.refresh, color: AppColors.primaryBlue),
                label: const Text(
                  'Retake Photo',
                  style: TextStyle(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(
                    color: AppColors.primaryBlue,
                    width: 2,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Consumer(
              builder: (context, ref, child) {
                return Expanded(
                  child: ElevatedButton.icon(
                    onPressed: state.isUploading
                        ? null
                        : () async {
                            final staffCode = ref.read(staffCodeProvider).text;
                            final fullName = ref.read(fullNameProvider).text;

                            final error = await notifier.uploadFace(
                              pensionId: staffCode.isNotEmpty
                                  ? staffCode
                                  : "TEMP_${DateTime.now().millisecondsSinceEpoch}",
                              name: fullName.isNotEmpty
                                  ? fullName
                                  : "Test User",
                            );

                            if (!context.mounted) return;

                            if (error != null) {
                              showToast(
                                error,
                                context: context,
                                position: StyledToastPosition.bottom,
                                backgroundColor: Colors.red,
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              );
                            } else {
                              showToast(
                                "Face registered successfully!",
                                context: context,
                                position: StyledToastPosition.bottom,
                                backgroundColor: Colors.green,
                                textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              );
                            }
                          },
                    icon: state.isUploading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Icon(Icons.check, color: Colors.white),
                    label: Text(
                      state.isUploading ? 'Uploading...' : 'Continue',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Light info
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  state.isProperLight
                      ? Icons.wb_sunny_outlined
                      : Icons.nightlight_outlined,
                  color: state.isProperLight
                      ? AppColors.primaryBlue
                      : Colors.orange,
                  size: 24,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                state.isProperLight ? 'GOOD LIGHT' : 'LOW LIGHT',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: state.isProperLight
                      ? AppColors.textGrey
                      : Colors.orange,
                ),
              ),
            ],
          ),

          // Main Action Button (Capture / Retake)
          GestureDetector(
            onTap: state.capturedImagePath != null
                ? () => notifier.retake()
                : (state.isFaceDetected
                      ? () => notifier.capturePhoto()
                      : null), // Disable if no face detected
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(
                  color:
                      (state.isFaceDetected || state.capturedImagePath != null)
                      ? Colors.blue.withValues(alpha: 0.2)
                      : Colors.grey.withValues(alpha: 0.3),
                  width: 8,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      (state.isFaceDetected || state.capturedImagePath != null)
                      ? AppColors.primaryBlue
                      : Colors.grey,
                ),
                child: Icon(
                  state.capturedImagePath != null
                      ? Icons.refresh
                      : Icons.camera_alt,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ),
          ),

          // Get Help
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.help_outline,
                  color: AppColors.primaryBlue,
                  size: 24,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'GET HELP',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textGrey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooterText() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 40.0),
      child: Text(
        'Please ensure your face is fully visible\nwithin the guide. Avoid wearing hats or\nglasses.',
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColors.textGrey, fontSize: 12, height: 1.5),
      ),
    );
  }
}

class _FaceTargetPainter extends CustomPainter {
  final bool isFaceDetected;

  _FaceTargetPainter({required this.isFaceDetected});

  @override
  void paint(Canvas canvas, Size size) {
    final cyanColor = isFaceDetected ? Colors.greenAccent : Colors.white;

    final paint = Paint()
      ..color = cyanColor
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const double length = 40.0;
    const double radius = 32.0;

    // Corner guides padding
    final rect = Rect.fromLTWH(20, 20, size.width - 40, size.height - 40);

    // Top Left
    var path = Path()
      ..moveTo(rect.left, rect.top + length)
      ..arcToPoint(
        Offset(rect.left + radius, rect.top),
        radius: const Radius.circular(radius),
      )
      ..lineTo(rect.left + length, rect.top);
    canvas.drawPath(path, paint);

    // Top Right
    path = Path()
      ..moveTo(rect.right - length, rect.top)
      ..arcToPoint(
        Offset(rect.right, rect.top + radius),
        radius: const Radius.circular(radius),
      )
      ..lineTo(rect.right, rect.top + length);
    canvas.drawPath(path, paint);

    // Bottom Right
    path = Path()
      ..moveTo(rect.right, rect.bottom - length)
      ..arcToPoint(
        Offset(rect.right - radius, rect.bottom),
        radius: const Radius.circular(radius),
      )
      ..lineTo(rect.right - length, rect.bottom);
    canvas.drawPath(path, paint);

    // Bottom Left
    path = Path()
      ..moveTo(rect.left + length, rect.bottom)
      ..arcToPoint(
        Offset(rect.left, rect.bottom - radius),
        radius: const Radius.circular(radius),
      )
      ..lineTo(rect.left, rect.bottom - length);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
