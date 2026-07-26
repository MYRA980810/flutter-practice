import 'package:flutter/animation.dart';

/// Animation tokens for the "Premium Nocturno" design system v1.0.
abstract final class AppMotion {
  static const fast = Duration(milliseconds: 180);
  static const normal = Duration(milliseconds: 200);
  static const slow = Duration(milliseconds: 220);
  static const curve = Curves.easeOut;
}
