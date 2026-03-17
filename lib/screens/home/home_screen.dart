import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/suggestion_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController controller = ScrollController();

  @override
  void initState() {
    super.initState();

    final provider = context.read<SuggestionProvider>();

    provider.fetchSuggestions();

    controller.addListener(() {
      if (controller.position.pixels == controller.position.maxScrollExtent) {
        provider.fetchSuggestions();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Suggestions")),
      body: Consumer<SuggestionProvider>(
        builder: (_, provider, __) {
          return ListView.builder(
            controller: controller,
            itemCount: provider.suggestions.length,
            itemBuilder: (_, index) {
              final item = provider.suggestions[index];

              return ListTile(
                title: Text(item.title),
                subtitle: Text(item.description),
              );
            },
          );
        },
      ),
    );
  }
}
