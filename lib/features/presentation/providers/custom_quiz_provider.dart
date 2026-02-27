import 'package:flutter_riverpod/legacy.dart';
import '../../domain/entities/question.dart';

final customQuizProvider =
    StateNotifierProvider<CustomQuizNotifier, List<Question>>((ref) {
  return CustomQuizNotifier();
});

class CustomQuizNotifier extends StateNotifier<List<Question>> {
  CustomQuizNotifier() : super([]);

  void addQuestion(Question question) {
    if (state.length < 10) {
      state = [...state, question];
    }
  }

  void deleteQuestion(int index) {
    final updated = [...state];
    updated.removeAt(index);
    state = updated;
  }
}