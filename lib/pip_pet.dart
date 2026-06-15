import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PetPip extends StatelessWidget {
  final String animationState; // 'story', 'quiz', 'right', 'wrong'

  const PetPip({
    super.key, 
    required this.animationState,
  });

  @override
  Widget build(BuildContext context) {
    // Map our semantic state strings to actual asset file paths
    String assetPath;
    switch (animationState) {
      case 'quiz':
        assetPath = 'assets/animations/quiz.json';
        break;
      case 'right':
        assetPath = 'assets/animations/right.json';
        break;
      case 'wrong':
        assetPath = 'assets/animations/wrong.json';
        break;
      case 'story':
      default:
        assetPath = 'assets/animations/story.json';
        break;
    }

    return Lottie.asset(
      assetPath,
      fit: BoxFit.contain,
      // Ensures that loops continue seamlessly for animations like waiting or idle
      animate: true, 
    );
  }
}