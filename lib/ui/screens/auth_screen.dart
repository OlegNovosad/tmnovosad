import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tmnovosad/ui/widgets/button_widget.dart';
import 'package:tmnovosad/ui/widgets/onboarding_widget.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(width: 0, color: Colors.transparent),
      borderRadius: BorderRadius.circular(10),
    );

    return Scaffold(
      body: OnboardingWidget(
        image: "assets/screen_2_image.png",
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 56),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Як вас величати?",
                style: TextStyle(
                  color: Color(0xFF27214D),
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: controller,
                cursorColor: Colors.black,
                decoration: InputDecoration(
                  border: border,
                  enabledBorder: border,
                  focusedBorder: border,
                  filled: true,
                  fillColor: Color(0xFFF3F1F1),
                  hintText: "Введіть ім'я",
                ),
                onChanged: (value) {
                  setState(() {});
                },
              ),
              SizedBox(height: 48),
              ButtonWidget(
                title: "Почати",
                onPressed: controller.text.isEmpty
                    ? null
                    : () => context.go("/home?name=${controller.text}"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
