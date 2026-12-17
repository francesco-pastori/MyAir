import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:MyAir/main.dart' as app;

void main() {
testWidgets('navbarUser', (WidgetTester tester) async {
    await Firebase.initializeApp();

    // Load app widget.
    app.main();
    await tester.pumpAndSettle();

    if(find.text('Sign In').evaluate().isNotEmpty){
      expect(find.text('MyAir'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      await tester.enterText(find.bySemanticsLabel('Email'), 'test@example.invalid');
      await tester.enterText(find.bySemanticsLabel('Password'), 'TEST_PASSWORD');

      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();
    }
    expect(find.text('Average Air Quality'), findsOneWidget);
    expect(find.text('Air quality over time'), findsOneWidget);
    expect(find.text('Saved locations'), findsOneWidget);

    await tester.tap(find.byKey(ValueKey("NavBarUser")));
    await tester.pumpAndSettle();
    expect(find.text('Change Password'), findsOneWidget);
    expect(find.text('Edit Profile'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Log Out'), findsOneWidget);
    expect(find.text('Switch to Dark Mode'), findsOneWidget);
    await tester.tap(find.byKey(ValueKey('darkModeButton')));
    await tester.pumpAndSettle();
    expect(find.text('Switch to Light Mode'), findsOneWidget);

    await tester.tap(find.byKey(ValueKey('changePasswordButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('backArrow')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey('editProfileButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('backArrow')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey('accountSettingsButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('backArrow')));
    await tester.pumpAndSettle();
  });
}