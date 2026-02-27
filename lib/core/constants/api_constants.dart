class ApiConstants {
  ApiConstants._();

  static const baseUrl = "https://the-trivia-api.com/api/questions";

  static String questionsByDifficulty(String difficulty) =>
      "$baseUrl?limit=10&difficulty=$difficulty";
}