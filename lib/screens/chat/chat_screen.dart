import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/chat_provider.dart';

class ChatScreen extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChatProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Assistant")),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: provider.messages.length,
              itemBuilder: (_, index) {
                final msg = provider.messages[index];

                return Align(
                  alignment: msg.sender == "user"
                      ? Alignment.centerRight
                      : Alignment.centerLeft,

                  child: Container(
                    padding: EdgeInsets.all(12),
                    margin: EdgeInsets.all(8),

                    decoration: BoxDecoration(
                      color: msg.sender == "user" ? Colors.blue : Colors.grey,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Text(msg.message),
                  ),
                );
              },
            ),
          ),

          Row(
            children: [
              Expanded(child: TextField(controller: controller)),

              IconButton(
                icon: Icon(Icons.send),
                onPressed: () {
                  context.read<ChatProvider>().sendMessage(controller.text);

                  controller.clear();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
