import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/quiz_remote_datasource.dart';
import '../../data/repositories/quiz_repository_impl.dart';
import '../../domain/usecases/get_questions.dart';
import '../../domain/entities/question.dart';
import 'package:http/http.dart' as http;

final quizProvider =
    StateNotifierProvider<QuizNotifier, AsyncValue<List<Question>>>((ref) {
  final client = ApiClient(http.Client());
  final datasource = QuizRemoteDatasource(client);
  final repository = QuizRepositoryImpl(datasource);
  final usecase = GetQuestions(repository);
  return QuizNotifier(usecase);
});

class QuizNotifier extends StateNotifier<AsyncValue<List<Question>>> {
  final GetQuestions getQuestions;

  QuizNotifier(this.getQuestions) : super(const AsyncData([]));

  Future<void> fetch(String difficulty) async {
    try {
      state = const AsyncLoading();
      final questions = await getQuestions(difficulty);
      state = AsyncData(questions);
    } catch (e, s) {
      state = AsyncError(e, s);
    }
  }
}