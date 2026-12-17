import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:MyAir/main.dart' as app;
import 'package:random_string/random_string.dart';

void main() {
  testWidgets('creation new user', (WidgetTester tester) async {
    await Firebase.initializeApp();

    // Load app widget.
    app.main();
    await tester.pumpAndSettle();

  if(find.text('Sign In').evaluate().isNotEmpty){
    //Sign In page
    expect(find.text('MyAir'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    //Sign Up page
    expect(find.text('Create Account'), findsOneWidget);
    
    await tester.enterText(
        find.byKey(ValueKey('emailCreation')), '${randomAlphaNumeric(10)}@example.invalid');
    await tester.enterText(
        find.byKey(ValueKey('passwordCreation')), 'TEST_PASSWORD');
    await tester.enterText(
        find.byKey(ValueKey('confirmpasswordCreation')), 'TEST_PASSWORD');
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();
  }
    expect(find.text('Average Air Quality'), findsOneWidget);
    expect(find.text('Air quality over time'), findsOneWidget);
    expect(find.text('Saved locations'), findsOneWidget);
  }); 

  testWidgets('delete account', (WidgetTester tester) async {
    await Firebase.initializeApp();

    // Load app widget.
    app.main();
    await tester.pumpAndSettle();

    if(find.text('Sign In').evaluate().isNotEmpty){
      //Sign In page
      expect(find.text('MyAir'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();

      //Sign Up page
      expect(find.text('Create Account'), findsOneWidget);

      await tester.enterText(
          find.byKey(ValueKey('emailCreation')), '${randomAlphaNumeric(10)}@example.invalid');
      await tester.enterText(
          find.byKey(ValueKey('passwordCreation')), 'TEST_PASSWORD');
      await tester.enterText(
          find.byKey(ValueKey('confirmpasswordCreation')), 'TEST_PASSWORD');
      await tester.tap(find.text('Create Account'));
      await tester.pumpAndSettle();
    }

    expect(find.text('Average Air Quality'), findsOneWidget);
    expect(find.text('Air quality over time'), findsOneWidget);
    expect(find.text('Saved locations'), findsOneWidget);

    await tester.tap(find.byKey(ValueKey("NavBarUser")));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('accountSettingsButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('deleteAccountButton')));
    await tester.pumpAndSettle();
    expect(find.text('MyAir'), findsOneWidget);
  });

  testWidgets('logout', (WidgetTester tester) async {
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
    await tester.tap(find.byKey(ValueKey("logOutButton")));
    await tester.pumpAndSettle();
    expect(find.text('MyAir'), findsOneWidget);    
  });
}
