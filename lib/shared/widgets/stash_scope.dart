import 'package:flutter/widgets.dart';
import 'package:stash/data/store/stash_store.dart';

class StashScope extends InheritedNotifier<StashStore> {
  const StashScope({
    required StashStore store,
    required super.child,
    super.key,
  }) : super(notifier: store);

  static StashStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<StashScope>();
    return scope!.notifier!;
  }
}
