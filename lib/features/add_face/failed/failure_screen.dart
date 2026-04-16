import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FailureScreen extends StatelessWidget {
  const FailureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B101B),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Bar
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E2433).withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 20,
                    ),
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      }
                    },
                  ),
                ),
              ),

              const Spacer(flex: 2),

              // Animated Rings / Illustration
              const Center(child: GlowingFailureIllustration()),

              const SizedBox(height: 32),

              // Texts
              const Text(
                'Scan Failed',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFF92855),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'We couldn\'t clearly capture your\nbiometrics. Please ensure you are\nfollowing the requirements.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 15,
                  height: 1.5,
                  letterSpacing: 0.2,
                ),
              ),

              const SizedBox(height: 40),

              // Requirements Cards
              _buildRequirementCard(
                iconWidget: const Icon(
                  Icons.light_mode_outlined,
                  color: Color(0xFF00E5FF),
                  size: 24,
                ),
                title: 'Poor Lighting',
                description:
                    'Ensure you are in a well-lit environment,\nfacing the light source.',
              ),
              const SizedBox(height: 16),
              _buildRequirementCard(
                iconWidget: Container(
                  width: 14,
                  height: 14,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00E5FF),
                    shape: BoxShape.circle,
                  ),
                ),
                title: 'Face Obscured',
                description:
                    'Please remove sunglasses, masks, or any\nheavy headwear.',
              ),

              const Spacer(flex: 3),

              // Buttons
              ElevatedButton(
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00E5FF),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Try Again',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  // Support center logic
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E2433),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Support Center',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRequirementCard({
    required Widget iconWidget,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2433).withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF1E2433),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: iconWidget,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 13,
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
}

class GlowingFailureIllustration extends StatelessWidget {
  const GlowingFailureIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    final redColor = const Color(0xFFF92855);

    return SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Ambient Glow Background
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  redColor.withValues(alpha: 0.15),
                  redColor.withValues(alpha: 0.0),
                ],
                stops: const [0.2, 0.8],
              ),
            ),
          ),

          // Custom rings and dots
          CustomPaint(
            size: const Size(200, 200),
            painter: FailureRingsPainter(),
          ),

          // Inner Hexagon with Exclamation
          CustomPaint(
            size: const Size(72, 72),
            painter: HexagonPainter(color: redColor),
          ),
        ],
      ),
    );
  }
}

class HexagonPainter extends CustomPainter {
  final Color color;

  HexagonPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Draw Hexagon with a shadow
    final shadowPaint = Paint()
      ..color = color.withValues(alpha: 0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    for (int i = 0; i < 6; i++) {
      final angle = (i * 60 - 30) * pi / 180;
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    canvas.drawPath(path, shadowPaint);
    canvas.drawPath(path, paint);

    // Draw Exclamation Mark in the center
    final texSpan = TextSpan(
      text: '!',
      style: TextStyle(
        color: const Color(0xFF0B101B), // Dark background color
        fontSize: 36,
        fontWeight: FontWeight.w900,
        height: 1.0,
      ),
    );
    final textPainter = TextPainter(
      text: texSpan,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );
    textPainter.layout();
    final offset = Offset(
      center.dx - (textPainter.width / 2),
      center.dy - (textPainter.height / 2),
    );
    textPainter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FailureRingsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final redColor = const Color(0xFFF92855);

    // Draw rings
    final radii = [50.0, 75.0, 100.0];
    final opacities = [0.3, 0.15, 0.05];

    for (int i = 0; i < radii.length; i++) {
      final paint = Paint()
        ..color = redColor.withValues(alpha: opacities[i])
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0;

      canvas.drawCircle(center, radii[i], paint);
    }

    // Draw dots
    final dotPaintRed = Paint()
      ..color = redColor
      ..style = PaintingStyle.fill;

    final dotPaintRedDim = Paint()
      ..color = redColor.withValues(alpha: 0.5)
      ..style = PaintingStyle.fill;

    // An orbit dot (top right)
    canvas.drawCircle(Offset(center.dx + 40, center.dy - 60), 4.5, dotPaintRed);

    // A smaller dim orbit dot (bottom left)
    canvas.drawCircle(
      Offset(center.dx - 45, center.dy + 35),
      2.5,
      dotPaintRedDim,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
