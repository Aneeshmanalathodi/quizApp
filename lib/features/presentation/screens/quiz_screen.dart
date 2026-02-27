import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/quiz_provider.dart';
import '../widgets/question_card.dart';
import '../widgets/option_tile.dart';
import '../widgets/hearts_widget.dart';
import 'result_screen.dart';
import 'package:get/get.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int index = 0;
  int score = 0;
  int lives = 3;

  void checkAnswer(String selected, String correct, int total) {
    if (selected == correct) {
      score += 10;
    } else {
      lives--;
    }

    if (lives <= 0 || index == total - 1) {
      Get.off(() => ResultScreen(score: score));
    } else {
      setState(() => index++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(quizProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Quiz"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: HeartsWidget(lives: lives),
          ),
        ],
      ),
      body: SafeArea(
        child: state.when(
          data: (questions) {
            final question = questions[index];

            return LayoutBuilder(
              builder: (context, constraints) {
                final isTablet = constraints.maxWidth > 600;

                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 80 : 20,
                    vertical: 20,
                  ),
                  child: Column(
                    children: [
                      QuestionCard(question: question.question),
                      const SizedBox(height: 20),
                      ...question.options.map(
                        (option) => OptionTile(
                          text: option,
                          onTap: () => checkAnswer(
                            option,
                            question.correctAnswer,
                            questions.length,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text("Error: ${e.toString()}")),
        ),
      ),
    );
  }
}
