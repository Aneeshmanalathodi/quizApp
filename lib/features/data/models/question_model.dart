
import '../../domain/entities/question.dart';

class QuestionModel extends Question {
  QuestionModel({
    required super.question,
    required super.options,
    required super.correctAnswer,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    final correct = json['correctAnswer'] as String;
    final incorrect = (json['incorrectAnswers'] as List<dynamic>)
        .cast<String>();

    final allOptions = [...incorrect, correct]..shuffle();

    return QuestionModel(
      question: json['question'],
      options: allOptions,
      correctAnswer: correct,
    );
  }
}