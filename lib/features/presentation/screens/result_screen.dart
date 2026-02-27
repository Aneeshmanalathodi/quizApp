

import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:get/get.dart';
import 'home_screen.dart';

class ResultScreen extends StatefulWidget {
  final int score;

  const ResultScreen({super.key, required this.score});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late ConfettiController controller;

  @override
  void initState() {
    super.initState();

    controller = ConfettiController(
      duration: const Duration(seconds: 3),
    );

    if (widget.score >= 70) {
      controller.play();
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showResultDialog();
    });
  }

  void _showResultDialog() {
    Future.delayed(const Duration(milliseconds: 800), () {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text("Quiz Completed 🎉"),
          content: Text(
            "Your final score is ${widget.score}",
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Get.offAll(() => const HomeScreen());
              },
              child: const Text("Back to Home"),
            ),
          ],
        ),
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Your Score",
                  style: TextStyle(
                    fontSize: (width * 0.06).clamp(20, 32),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "${widget.score}",
                  style: TextStyle(
                    fontSize: (width * 0.12).clamp(40, 70),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: controller,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
            ),
          ),
        ],
      ),
    );
  }
}