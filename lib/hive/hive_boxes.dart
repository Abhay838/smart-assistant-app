import 'package:hive/hive.dart';

import '../models/chat_model.dart';

class HiveBoxes {
  static Box<ChatMessage> getChatBox() => Hive.box<ChatMessage>('chat_box');
}
