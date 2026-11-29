import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// Lottie animations bundled in assets/animations (from LottieFiles; credits
/// in assets/animations/CREDITS.md).
enum AppAnimation {
  trophy('trophy'),
  meditation('meditation'),
  sunrise('sunrise'),
  unlock('unlock'),
  inviteFriends('invite_friends'),
  clouds('clouds'),
  tree('tree');

  const AppAnimation(this.file);
  final String file;

  String get asset => 'assets/animations/$file.json';
}

/// Plays a bundled Lottie animation. Shows a still frame when the system
/// "remove animations" setting is on (or [AppLottie.animate] is false in tests).
class AppLottie extends StatelessWidget {
  const AppLottie(
    this.animation, {
    super.key,
    this.width,
    this.height,
    this.repeat = true,
    this.controller,
    this.onLoaded,
    this.semanticLabel,
  });

  final AppAnimation animation;
  final double? width;
  final double? height;
  final bool repeat;

  /// Drive the animation manually (overrides [repeat]).
  final AnimationController? controller;
  final void Function(LottieComposition)? onLoaded;
  final String? semanticLabel;

  /// Set to false in widget tests so `pumpAndSettle` can settle.
  static bool animate = true;

  @override
  Widget build(BuildContext context) {
    final play = animate && !MediaQuery.disableAnimationsOf(context);
    final lottie = Lottie.asset(
      animation.asset,
      width: width,
      height: height,
      fit: BoxFit.contain,
      repeat: repeat,
      animate: controller == null ? play : null,
      controller: controller,
      onLoaded: onLoaded,
      frameRate: FrameRate.max,
      errorBuilder: (context, _, _) => SizedBox(width: width, height: height),
    );
    return semanticLabel == null
        ? ExcludeSemantics(child: lottie)
        : Semantics(label: semanticLabel, image: true, child: ExcludeSemantics(child: lottie));
  }
}
