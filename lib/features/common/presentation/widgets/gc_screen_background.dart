import 'package:flutter/material.dart';

class GcScreenBackground extends StatelessWidget {
  const GcScreenBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFFFFBFA0), // GC = medium salmon orange
        child: SafeArea(child: child),
      ),
    );
  }
}
