import 'package:flutter/material.dart';

class BbScreenBackground extends StatelessWidget {
  const BbScreenBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFFD9CCF5), // BB = lavender
        child: SafeArea(child: child),
      ),
    );
  }
}
