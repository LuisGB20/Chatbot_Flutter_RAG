import 'package:chatbot_app/infrastructure/config/api_client.dart';
import 'package:chatbot_app/presentation/providers/theme_provider.dart';
import 'package:chatbot_app/presentation/screens/chat_screen.dart';
import 'package:chatbot_app/presentation/providers/chat_provider.dart';
import 'package:chatbot_app/presentation/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  initDio();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Builder(
        builder: (context) {
          // Aquí el context ya tiene acceso a los providers
          return MaterialApp(
            title: "ChatBot Menu",
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: context.watch<ThemeProvider>().themeMode,
            home: const ChatScreen(),
          );
        },
      ),
    );
  }
}
