import '../core/api/api_service.dart';
import '../models/suggestion_model.dart';

class SuggestionRepository {
  final ApiService api;

  SuggestionRepository(this.api);

  Future<List<Suggestion>> getSuggestions(int page) async {
    final data = await api.fetchSuggestions(page);

    return data.map((e) => Suggestion.fromJson(e)).toList();
  }
}
