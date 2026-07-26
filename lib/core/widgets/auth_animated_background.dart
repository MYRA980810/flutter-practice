import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Animated shader background for auth screens — rotating stage laser
/// beams, floating sparkle particles and an ambient glow, ported from the
/// reference HTML/GLSL and retinted to the app's violet palette.
///
/// Paints itself only; wrap it in `Positioned.fill` (inside a [Stack]) so it
/// always covers the full screen regardless of the foreground content's
/// height — a [CustomPaint] with a child sizes itself to that child instead.
class AuthAnimatedBackground extends StatefulWidget {
  const AuthAnimatedBackground({super.key});

  @override
  State<AuthAnimatedBackground> createState() =>
      _AuthAnimatedBackgroundState();
}

class _AuthAnimatedBackgroundState extends State<AuthAnimatedBackground>
    with SingleTickerProviderStateMixin {
  ui.FragmentShader? _shader;
  late final Ticker _ticker;
  Duration _elapsed = Duration.zero;
  Offset? _pointer;

  @override
  void initState() {
    super.initState();
    _loadShader();
    _ticker = createTicker((elapsed) => setState(() => _elapsed = elapsed))
      ..start();
  }

  Future<void> _loadShader() async {
    final program = await ui.FragmentProgram.fromAsset(
      'assets/shaders/auth_background.frag',
    );
    if (!mounted) return;
    setState(() => _shader = program.fragmentShader());
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shader = _shader;
    return ColoredBox(
      color: const Color(0xFF09090B),
      child: GestureDetector(
        onPanUpdate: (details) =>
            setState(() => _pointer = details.localPosition),
        child: SizedBox.expand(
          child: CustomPaint(
            painter: shader == null
                ? null
                : _AuthBackgroundPainter(
                    shader: shader,
                    time: _elapsed.inMicroseconds /
                        Duration.microsecondsPerSecond,
                    pointer: _pointer,
                  ),
          ),
        ),
      ),
    );
  }
}

class _AuthBackgroundPainter extends CustomPainter {
  _AuthBackgroundPainter({
    required this.shader,
    required this.time,
    required this.pointer,
  });

  final ui.FragmentShader shader;
  final double time;
  final Offset? pointer;

  @override
  void paint(Canvas canvas, Size size) {
    final effectivePointer =
        pointer ?? Offset(size.width / 2, size.height / 2);
    shader
      ..setFloat(0, size.width)
      ..setFloat(1, size.height)
      ..setFloat(2, time)
      ..setFloat(3, effectivePointer.dx)
      ..setFloat(4, effectivePointer.dy);
    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  @override
  bool shouldRepaint(covariant _AuthBackgroundPainter oldDelegate) => true;
}
