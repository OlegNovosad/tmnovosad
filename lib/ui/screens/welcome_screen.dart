import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tmnovosad/ui/widgets/button_widget.dart';
import 'package:tmnovosad/ui/widgets/onboarding_widget.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnboardingWidget(
        image: "assets/screen_1_image.png",
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 56),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Натуральний мед",
                style: TextStyle(
                  color: Color(0xFF27214D),
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Зібраний в екологічному районі з дотриманням усіх санітарних норм",
                style: TextStyle(fontSize: 16, color: Color(0xFF5D577E)),
              ),
              SizedBox(height: 56),
              ButtonWidget(
                title: "Продовжити",
                onPressed: () => context.push("/auth"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
