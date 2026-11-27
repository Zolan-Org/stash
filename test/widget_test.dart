import 'package:flutter_test/flutter_test.dart';
import 'package:stash/app.dart';
import 'package:stash/data/store/stash_store.dart';

void main() {
  testWidgets('home shows the safe to spend number', (tester) async {
    await tester.pumpWidget(StashApp(store: StashStore()));
    expect(find.text('Stash'), findsOneWidget);
    expect(find.text('SAFE TO SPEND TODAY'), findsOneWidget);
    expect(find.text('Must spend'), findsWidgets);
  });
}
