import 'package:flutter/material.dart';
import 'package:islami/utils/assets_manager.dart';

class SebhaBody extends StatelessWidget {
  final double rotation;
  final VoidCallback onTap;

  const SebhaBody({
    super.key,
    required this.rotation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 70),
            child: AnimatedRotation(
              turns: rotation,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              child: Image.asset(
                AssetsManager.sebhaBody,
                width: 320,
              ),
            ),
          ),

          Image.asset(
            AssetsManager.sebhaHead,
            width: 100,
          ),
        ],
      ),
    );
  }
}