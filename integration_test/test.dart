import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:my_air/flutter_flow/flutter_flow_drop_down.dart';
import 'package:my_air/flutter_flow/flutter_flow_icon_button.dart';
import 'package:my_air/flutter_flow/flutter_flow_widgets.dart';
import 'package:my_air/flutter_flow/flutter_flow_theme.dart';
import 'package:my_air/index.dart';
import 'package:my_air/main.dart';
import 'package:my_air/flutter_flow/flutter_flow_util.dart';

import 'package:provider/provider.dart';
import 'package:my_air/backend/firebase/firebase_config.dart';
import 'package:my_air/auth/firebase_auth/auth_util.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    _overrideOnError();
    await initFirebase();

    await FlutterFlowTheme.initialize();
  });

  setUp(() async {
    await authManager.signOut();
    FFAppState.reset();
    final appState = FFAppState();
    await appState.initializePersistedState();
  });

  group('authentication', () {
    testWidgets('correct credetials login', (WidgetTester tester) async {
      await tester.pumpWidget(ChangeNotifierProvider(
        create: (context) => FFAppState(),
        child: MyApp(),
      ));

      expect(find.text('MyAir'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      await tester.enterText(
          find.bySemanticsLabel(RegExp('Email')), 'test@example.invalid');
      await tester.enterText(
          find.bySemanticsLabel(RegExp('Password')), 'TEST_PASSWORD');
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();
      expect(find.text('Average Air Quality'), findsOneWidget);
      expect(find.text('Air quality over time'), findsOneWidget);
      expect(find.text('Saved locations'), findsOneWidget);
      await tester.tap(find.byKey(ValueKey('NavBarMap')));
      await tester.pumpAndSettle();
      await tester.enterText(
          find.byKey(ValueKey('PlacePicker_e21y')), 'Napoli');
      expect(find.byKey(ValueKey('Text_rgrb')), findsNothing);
      await tester.tap(find.byKey(ValueKey('Container_01y1')));
      await tester.pumpAndSettle();
      expect(find.byKey(ValueKey('\"AQImap\"')), findsOneWidget);
    });

    testWidgets('navigation using navbar', (WidgetTester tester) async {
      await tester.pumpWidget(ChangeNotifierProvider(
        create: (context) => FFAppState(),
        child: MyApp(),
      ));

      expect(find.text('MyAir'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      await tester.enterText(
          find.bySemanticsLabel(RegExp('Email')), 'test@example.invalid');
      await tester.enterText(
          find.bySemanticsLabel(RegExp('Password')), 'TEST_PASSWORD');
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();
      expect(find.text('Average Air Quality'), findsOneWidget);
      expect(find.text('Air quality over time'), findsOneWidget);
      expect(find.text('Saved locations'), findsOneWidget);
    });

    testWidgets('creation new user', (WidgetTester tester) async {
      await tester.pumpWidget(ChangeNotifierProvider(
        create: (context) => FFAppState(),
        child: MyApp(),
      ));

      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();
      expect(find.byType(TextFormField), findsNWidgets(3));
      expect(find.text('Create an account'), findsOneWidget);
      await tester.enterText(
          find.bySemanticsLabel(RegExp('Email')), 'test@example.invalid');
      await tester.enterText(
          find.bySemanticsLabel(RegExp('Password')), 'TEST_PASSWORD');
      await tester.enterText(
          find.bySemanticsLabel(RegExp('Confirm Password')), 'TEST_PASSWORD');
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();
      expect(find.text('Average Air Quality'), findsOneWidget);
    });

    testWidgets('incorrect log in', (WidgetTester tester) async {
      await tester.pumpWidget(ChangeNotifierProvider(
        create: (context) => FFAppState(),
        child: MyApp(),
      ));

      expect(find.text('MyAir'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      await tester.enterText(
          find.byKey(ValueKey('emailAddress_pzkb')), 'test@example.invalid');
      await tester.enterText(find.byKey(ValueKey('password_uicx')), 'TEST_PASSWORD');
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle(
        Duration(milliseconds: 1000),
        EnginePhase.sendSemanticsUpdate,
        Duration(milliseconds: 3000),
      );
      expect(find.text('Log In'), findsOneWidget);
    });
  });

  group('navigation', () {});

  testWidgets('testname', (WidgetTester tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (context) => FFAppState(),
      child: MyApp(),
    ));

    await tester.tap(find.byKey(ValueKey('Expandable_mo90')));
    await tester.tap(find.byKey(ValueKey('ChoiceChips_kgia')));
    await tester.tap(find.byKey(ValueKey('PlacePicker_339h')));
    await tester.enterText(find.byKey(ValueKey('PlacePicker_339h')), 'Milan');
    expect(find.byKey(ValueKey('PageView_rsqp')), findsOneWidget);
  });
}

// There are certain types of errors that can happen during tests but
// should not break the test.
void _overrideOnError() {
  final originalOnError = FlutterError.onError!;
  FlutterError.onError = (errorDetails) {
    if (_shouldIgnoreError(errorDetails.toString())) {
      return;
    }
    originalOnError(errorDetails);
  };
}

bool _shouldIgnoreError(String error) {
  // It can fail to decode some SVGs - this should not break the test.
  if (error.contains('ImageCodecException')) {
    return true;
  }
  // Overflows happen all over the place,
  // but they should not break tests.
  if (error.contains('overflowed by')) {
    return true;
  }
  // Sometimes some images fail to load, it generally does not break the test.
  if (error.contains('No host specified in URI') ||
      error.contains('EXCEPTION CAUGHT BY IMAGE RESOURCE SERVICE')) {
    return true;
  }
  // These errors should be avoided, but they should not break the test.
  if (error.contains('setState() called after dispose()')) {
    return true;
  }

  return false;
}
