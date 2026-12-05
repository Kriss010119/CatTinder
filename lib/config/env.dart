class Env {
  static const catApiKey = String.fromEnvironment('CAT_API_KEY');

  static bool get hasCatApiKey => catApiKey.isNotEmpty;
}
