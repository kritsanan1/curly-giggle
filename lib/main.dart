import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'config/app_theme.dart';
import 'app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    const ProviderScope(
      child: ContentflowProApp(),
    ),
  );
}

class ContentflowProApp extends ConsumerWidget {
  const ContentflowProApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Contentflow Pro',
      theme: AppTheme.lightTheme(),
      routerConfig: router,
    );
  }
}
