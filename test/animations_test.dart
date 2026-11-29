import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lottie/lottie.dart';
import 'package:socialight/widgets/app_lottie.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final animation in AppAnimation.values) {
    test('${animation.file} is bundled and parses as Lottie', () async {
      final data = await rootBundle.load(animation.asset);
      final composition = await LottieComposition.fromByteData(data);
      expect(composition.duration, greaterThan(Duration.zero));
      expect(composition.bounds.width, greaterThan(0));
    });
  }
}
