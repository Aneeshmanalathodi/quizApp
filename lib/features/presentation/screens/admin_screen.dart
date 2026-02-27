import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/custom_quiz_provider.dart';
import '../../domain/entities/question.dart';

class AdminScreen extends ConsumerStatefulWidget {
  const AdminScreen({super.key});

  @override
  ConsumerState<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends ConsumerState<AdminScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController questionController =
      TextEditingController();

  final List<TextEditingController> optionControllers =
      List.generate(4, (_) => TextEditingController());

  int selectedCorrectIndex = 0;

  @override
  void dispose() {
    questionController.dispose();
    for (var controller in optionControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addQuestion() {
    if (!_formKey.currentState!.validate()) return;

    final question = Question(
      question: questionController.text.trim(),
      options:
          optionControllers.map((e) => e.text.trim()).toList(),
      correctAnswer:
          optionControllers[selectedCorrectIndex].text.trim(),
    );

    ref.read(customQuizProvider.notifier).addQuestion(question);

    questionController.clear();
    for (var c in optionControllers) {
      c.clear();
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Question Added Successfully"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Mode - Add Question"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width < 600 ? 20 : width * 0.2,
            vertical: 20,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                /// Question Field
                const Text(
                  "Question",
                  style: TextStyle(
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: questionController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    hintText: "Enter Question",
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty
                          ? "Please enter question"
                          : null,
                ),

                const SizedBox(height: 24),

                const Text(
                  "Answer Options",
                  style: TextStyle(
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),

                ...List.generate(4, (index) {
                  return Padding(
                    padding:
                        const EdgeInsets.only(bottom: 14),
                    child: Row(
                      children: [
                        Radio<int>(
                          value: index,
                          groupValue:
                              selectedCorrectIndex,
                          onChanged: (value) {
                            setState(() {
                              selectedCorrectIndex =
                                  value!;
                            });
                          },
                        ),
                        Expanded(
                          child: TextFormField(
                            controller:
                                optionControllers[index],
                            decoration:
                                InputDecoration(
                              hintText:
                                  "Enter Option ${index + 1}",
                              border:
                                  OutlineInputBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(12),
                              ),
                            ),
                            validator: (value) =>
                                value == null ||
                                        value.isEmpty
                                    ? "Enter option ${index + 1}"
                                    : null,
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _addQuestion,
                    style:
                        ElevatedButton.styleFrom(
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                                12),
                      ),
                    ),
                    child: const Text(
                      "Add Question",
                      style: TextStyle(
                          fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}