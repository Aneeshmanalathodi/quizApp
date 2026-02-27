import '../../../../core/network/api_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/question_model.dart';

class QuizRemoteDatasource {
  final ApiClient client;

  QuizRemoteDatasource(this.client);

  Future<List<QuestionModel>> getQuestions(String difficulty) async {
    final data = await client.get(
      ApiConstants.questionsByDifficulty(difficulty),
    );

    return (data as List)
        .map((q) => QuestionModel.fromJson(q))
        .toList();
  }
}