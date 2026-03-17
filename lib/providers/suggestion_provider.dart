import 'package:flutter/material.dart';

import '../repositories/suggestion_repository.dart';

class SuggestionProvider extends ChangeNotifier {
  final SuggestionRepository repo;

  SuggestionProvider(this.repo);

  List suggestions = [];

  bool isLoading = false;
  bool hasMore = true;

  int page = 1;

  Future<void> fetchSuggestions() async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    notifyListeners();

    final result = await repo.getSuggestions(page);

    if (result.isEmpty) {
      hasMore = false;
    } else {
      suggestions.addAll(result);
      page++;
    }

    isLoading = false;
    notifyListeners();
  }
}
