import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/chat_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final messages = context.watch<ChatProvider>().messages;

    return Scaffold(
      appBar: AppBar(title: Text("Chat History")),

      body: ListView.builder(
        itemCount: messages.length,
        itemBuilder: (_, index) {
          final msg = messages[index];

          return ListTile(title: Text(msg.message), subtitle: Text(msg.sender));
        },
      ),
    );
  }
}
