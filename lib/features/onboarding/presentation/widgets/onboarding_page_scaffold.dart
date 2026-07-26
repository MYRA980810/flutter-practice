import 'package:flutter/material.dart';

/// Anchors onboarding slide content top-to-bottom like a fixed layout
/// (so [Spacer] can push the CTA to the bottom edge) while still scrolling
/// instead of overflowing on screens too short to fit everything.
class OnboardingPageScaffold extends StatelessWidget {
  const OnboardingPageScaffold({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(child: Column(children: children)),
            ),
          );
        },
      ),
    );
  }
}
