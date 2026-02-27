import '../../domain/entities/question.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../datasources/quiz_remote_datasource.dart';

class QuizRepositoryImpl implements QuizRepository {
  final QuizRemoteDatasource datasource;

  QuizRepositoryImpl(this.datasource);

  @override
  Future<List<Question>> getQuestions(String difficulty) {
    return datasource.getQuestions(difficulty);
  }
}