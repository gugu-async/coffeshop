import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/core/utils/state/riverpod.dart';
import 'package:coffeshop/src/core/router/app_router.dart';
import 'package:coffeshop/src/core/theme/app_themes.dart';

void main() => runApp(const ProviderScope(child: MyApp()));

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ref.watch(isDarkModeProvider)
          ? AppThemes.darkTheme
          : AppThemes.ligthTheme,
      routerConfig: appRouter,
    );
  }
}
