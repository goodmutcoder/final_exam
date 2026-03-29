import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/notes/presentation/providers/theme_provider.dart';
import 'app_router.dart';

class SmartVisionJournalApp extends ConsumerStatefulWidget {
  const SmartVisionJournalApp({super.key});

  @override
  ConsumerState<SmartVisionJournalApp> createState() => _SmartVisionJournalAppState();
}

class _SmartVisionJournalAppState extends ConsumerState<SmartVisionJournalApp> {
  late final _router = AppRouter.create();

  @override
  Widget build(BuildContext context) {
    final isDark = ref.watch(themeProvider);
    return MaterialApp.router(
      title: 'Smart Vision Journal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      routerConfig: _router.config(),
    );
  }
}
