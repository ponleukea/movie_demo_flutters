class ApiEndPoit {
  ApiEndPoit._internal();

  static final ApiEndPoit _instance = ApiEndPoit._internal();
  static ApiEndPoit get instance => _instance;

  String get moviesList => '/movies.json';
}
