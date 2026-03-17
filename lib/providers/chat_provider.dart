import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../core/api/api_service.dart';
import '../models/chat_model.dart';

class ChatProvider extends ChangeNotifier {
  final ApiService api;

  List<ChatMessage> messages = [];

  ChatProvider(this.api) {
    loadMessages();
  }

  void loadMessages() {
    final box = Hive.box<ChatMessage>('chat_box');
    messages = box.values.toList();
    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    final box = Hive.box<ChatMessage>('chat_box');

    final userMsg = ChatMessage(sender: "user", message: text);
    box.add(userMsg);

    messages.add(userMsg);
    notifyListeners();

    final reply = await api.sendMessage(text);

    final botMsg = ChatMessage(sender: "assistant", message: reply);

    box.add(botMsg);
    messages.add(botMsg);

    notifyListeners();
  }
}
