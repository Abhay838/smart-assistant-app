import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'core/api/api_service.dart';
import 'models/chat_model.dart';
import 'providers/theme_provider.dart';
import 'providers/chat_provider.dart';
import 'providers/suggestion_provider.dart';
import 'repositories/suggestion_repository.dart';
import 'screens/home/home_screen.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(ChatMessageAdapter());

  await Hive.openBox<ChatMessage>('chat_box');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),

        ChangeNotifierProvider(
          create: (_) => SuggestionProvider(SuggestionRepository(ApiService())),
        ),

        ChangeNotifierProvider(create: (_) => ChatProvider(ApiService())),
      ],

      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,

            title: 'Smart Assistant',

            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.mode,

            home: HomeScreen(), // ✅ START FROM HOME SCREEN
          );
        },
      ),
    );
  }
}
