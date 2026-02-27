import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import '../providers/custom_quiz_provider.dart';
import '../widgets/question_card.dart';
import '../widgets/option_tile.dart';

class CustomQuizPlayScreen extends ConsumerWidget {
  const CustomQuizPlayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions = ref.watch(customQuizProvider);
    final width = MediaQuery.of(context).size.width;

    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Custom Quiz"),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
        ),
        body: const Center(
          child: Text(
            "No Custom Questions Available",
            style: TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    final question = questions.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Custom Quiz"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width < 600 ? 20 : width * 0.15,
            vertical: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              QuestionCard(question: question.question),
              const SizedBox(height: 24),

              ...question.options.map(
                (option) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: OptionTile(
                    text: option,
                    onTap: () {
                      // Add answer logic here
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}