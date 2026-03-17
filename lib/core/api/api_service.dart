class ApiService {
  Future<List<Map<String, dynamic>>> fetchSuggestions(int page) async {
    await Future.delayed(Duration(seconds: 1));

    return List.generate(
      10,
      (index) => {
        "id": index + (page * 10),
        "title": "Suggestion ${index + 1}",
        "description": "This is suggestion description",
      },
    );
  }

  Future<String> sendMessage(String message) async {
    await Future.delayed(Duration(seconds: 1));

    return "AI Reply: $message explained simply.";
  }
}
