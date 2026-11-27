import 'package:flutter/material.dart';
import 'package:stash/app.dart';
import 'package:stash/data/store/stash_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = StashStore();
  await store.load();
  runApp(StashApp(store: store));
}
