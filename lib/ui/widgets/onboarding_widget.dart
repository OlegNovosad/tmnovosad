import 'package:flutter/material.dart';
import 'package:tmnovosad/main.dart';

class OnboardingWidget extends StatelessWidget {
  final String image;
  final Widget child;

  const OnboardingWidget({super.key, required this.image, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: primaryColor,
      child: Stack(
        children: [
          Positioned(
            top: 52,
            left: 0,
            right: 0,
            child: Padding(
              padding: EdgeInsets.all(36),
              child: Image.asset(image),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Spacer(), child],
          ),
        ],
      ),
    );
  }
}
