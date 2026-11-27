import 'package:flutter/material.dart';
import 'package:stash/core/theme/app_theme.dart';
import 'package:stash/data/store/stash_store.dart';
import 'package:stash/features/shell/app_shell.dart';
import 'package:stash/shared/widgets/stash_scope.dart';

class StashApp extends StatelessWidget {
  const StashApp({required this.store, super.key});

  final StashStore store;

  @override
  Widget build(BuildContext context) {
    return StashScope(
      store: store,
      child: MaterialApp(
        title: 'Stash',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: const AppShell(),
      ),
    );
  }
}
