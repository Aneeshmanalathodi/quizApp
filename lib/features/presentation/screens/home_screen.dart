import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import '../providers/quiz_provider.dart';
import '../widgets/difficulty_button.dart';
import 'quiz_screen.dart';
import 'admin_screen.dart';
import 'custom_quiz_play_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isTablet = constraints.maxWidth > 600;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? size.width * 0.25 : size.width * 0.07,
                vertical: size.height * 0.04,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "TriviaX",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isTablet ? 40 : 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: size.height * 0.05),

                  DifficultyButton(
                    title: "Easy",
                    onTap: () {
                      ref.read(quizProvider.notifier).fetch("easy");
                      Get.to(() => const QuizScreen());
                    },
                  ),
                  SizedBox(height: size.height * 0.02),

                  DifficultyButton(
                    title: "Medium",
                    onTap: () {
                      ref.read(quizProvider.notifier).fetch("medium");
                      Get.to(() => const QuizScreen());
                    },
                  ),
                  SizedBox(height: size.height * 0.02),

                  DifficultyButton(
                    title: "Hard",
                    onTap: () {
                      ref.read(quizProvider.notifier).fetch("hard");
                      Get.to(() => const QuizScreen());
                    },
                  ),
                  SizedBox(height: size.height * 0.04),

                  DifficultyButton(
                    title: "Admin Mode",
                    onTap: () => Get.to(() => const AdminScreen()),
                  ),
                  SizedBox(height: size.height * 0.02),

                  DifficultyButton(
                    title: "Play Custom Quiz",
                    onTap: () => Get.to(() => const CustomQuizPlayScreen()),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}