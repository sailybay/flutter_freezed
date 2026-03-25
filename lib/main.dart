import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'router/app_router.dart';

void main() {
  runApp(const MyApp());
}

/// Корневой виджет приложения.
/// Использует MaterialApp.router вместо MaterialApp для поддержки go_router.
/// flutter_localizations подключены для поддержки intl (ru/en).
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,

      // --- Локализация (intl + flutter_localizations) ---
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // English
        Locale('ru'), // Russian
      ],
      // По умолчанию используем locale устройства,
      // переключение происходит внутри HomeScreen через intl.Intl.defaultLocale
      locale: const Locale('en'),

      // --- GoRouter ---
      routerConfig: appRouter,

      // --- Тема ---
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
    );
  }
}
