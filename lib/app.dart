import 'package:flutter/material.dart';
import 'package:stash/core/theme/app_theme.dart';
import 'package:stash/data/store/stash_store.dart';
import 'package:stash/features/shell/app_shell.dart';
import 'package:stash/l10n/app_localizations.dart';
import 'package:stash/shared/widgets/stash_scope.dart';

class StashApp extends StatelessWidget {
  const StashApp({required this.store, super.key});

  final StashStore store;

  @override
  Widget build(BuildContext context) {
    return StashScope(
      store: store,
      child: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          return MaterialApp(
            title: 'Stash',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            locale: store.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const AppShell(),
          );
        },
      ),
    );
  }
}
