import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme.dart';
import 'app_lottie.dart';
import 'xp.dart';

/// The layout shared by every screen in the mockups: a sky-blue header with
/// decorations (clouds, birds, a tree) and a white card with large rounded top
/// corners holding the page content.
class SkyScaffold extends StatelessWidget {
  const SkyScaffold({
    super.key,
    required this.body,
    this.skyHeight = 64,
    this.decorations = const [],
    this.leading,
    this.cardColor = Colors.white,
    this.showXp = true,
  });

  final Widget body;

  /// Height of the visible sky below the status bar. Changes animate.
  final double skyHeight;

  /// Widgets (usually [Positioned]) drawn in the sky, behind the card.
  /// Coordinates are relative to the area just below the status bar.
  final List<Widget> decorations;

  /// Top-left button, e.g. [MenuButton].
  final Widget? leading;

  final Color cardColor;

  /// Shows the player's XP in the top-right corner (off for sign-in screens).
  final bool showXp;

  static const _cardRadius = BorderRadius.vertical(top: Radius.elliptical(110, 90));

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    return Scaffold(
      backgroundColor: AppColors.sky,
      body: TweenAnimationBuilder<double>(
        tween: Tween(end: skyHeight),
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        builder: (context, sky, _) {
          final cardTop = topInset + sky;
          return Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: topInset,
                height: sky + 40,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Positioned.fill(child: CloudLayer()),
                    ...decorations,
                  ],
                ),
              ),
              Positioned.fill(
                top: cardTop,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: _cardRadius,
                    boxShadow: const [
                      BoxShadow(color: Color(0x40000000), blurRadius: 6, offset: Offset(0, -1)),
                    ],
                  ),
                  child: ClipRRect(borderRadius: _cardRadius, child: body),
                ),
              ),
              if (leading != null) Positioned(top: topInset + 4, left: 8, child: leading!),
              if (showXp) Positioned(top: topInset + 10, right: 14, child: const XpBadge()),
            ],
          );
        },
      ),
    );
  }
}

/// A loose flock of gulls, as on the "Add friends" screen.
class Birds extends StatelessWidget {
  const Birds({super.key, this.width = 260});

  final double width;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(size: Size(width, 70), painter: _BirdsPainter()),
    );
  }
}

class _BirdsPainter extends CustomPainter {
  static const _birds = [(0.06, 0.45), (0.25, 0.70), (0.13, 0.95), (0.70, 0.50), (0.90, 0.80)];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF8A9096)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (final (fx, fy) in _birds) {
      final c = Offset(fx * size.width, fy * size.height);
      final path = Path()
        ..moveTo(c.dx - 10, c.dy - 4)
        ..quadraticBezierTo(c.dx - 5, c.dy - 6, c.dx, c.dy)
        ..quadraticBezierTo(c.dx + 5, c.dy - 6, c.dx + 10, c.dy - 4);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// The swaying "Tree in the wind" LottieFiles animation peeking over the
/// login card.
class TreeTop extends StatelessWidget {
  const TreeTop({super.key, this.width = 300});

  final double width;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AppLottie(AppAnimation.tree, width: width, height: width * 774 / 881),
    );
  }
}

/// Animated clouds drifting across the sky (the "Clouds loop" LottieFiles
/// animation), drawn larger than the screen so a few big clouds pass by.
class CloudLayer extends StatelessWidget {
  const CloudLayer({super.key, this.scale = 1.15});

  /// Animation width as a multiple of the screen width.
  final double scale;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth * scale;
          final height = width * 1080 / 1920;
          // Keep the band of clouds near the top of the sky on every screen.
          final bandY = math.min(constraints.maxHeight * 0.3, 70.0);
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: (constraints.maxWidth - width) / 2,
                top: bandY - height / 2,
                width: width,
                height: height,
                child: const AppLottie(AppAnimation.clouds),
              ),
            ],
          );
        },
      ),
    );
  }
}
