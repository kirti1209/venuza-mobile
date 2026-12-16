import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';

import '../core/di/injection.dart';
import '../core/router/app_router.dart';
import '../core/theme/venuz_theme.dart';
import '../i18n/strings.g.dart';
import '../core/config/app_config.dart';

/// Root application widget.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final config = getIt<AppConfig>();
    final router = getIt<AppRouter>().router;

    return TranslationProvider(
      child: _VenuzaApp(title: config.appName, router: router),
    );
  }
}

class _VenuzaApp extends StatelessWidget {
  const _VenuzaApp({required this.title, required this.router});

  final String title;
  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: title,
      debugShowCheckedModeBanner: false,
      theme: VenuzaTheme.light,
      darkTheme: VenuzaTheme.dark,
      // Design freeze is dark-first.
      themeMode: ThemeMode.dark,
      locale: TranslationProvider.of(context).flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    );
  }
}
