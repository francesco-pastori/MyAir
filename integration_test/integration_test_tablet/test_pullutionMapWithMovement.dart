import 'package:MyAir/flutter_flow/flutter_flow_place_picker.dart';
import 'package:MyAir/flutter_flow/place.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:MyAir/flutter_flow/lat_lng.dart';
import 'package:MyAir/main.dart' as app;

void main() {

  testWidgets('pollutionMapChangePlace', (WidgetTester tester) async {
    await Firebase.initializeApp();

    // Load app widget.
    app.main();
    await tester.pumpAndSettle();

    //login if needed
    if(find.text('Sign In').evaluate().isNotEmpty){
      expect(find.text('MyAir'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      await tester.enterText(find.bySemanticsLabel('Email'), 'test@example.invalid');
      await tester.enterText(find.bySemanticsLabel('Password'), 'TEST_PASSWORD');

      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();
    }

    //switch to map page
    expect(find.text('Average Air Quality'), findsOneWidget);
    expect(find.text('Air quality over time'), findsOneWidget);
    expect(find.text('Saved locations'), findsOneWidget);
    await tester.tap(find.byKey(ValueKey("NavBarMap")));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('pollutionMap')),findsOneWidget);
    expect(find.byKey(ValueKey('flipcardmap')), findsOneWidget);

    //check the initial value of the aqi (usually milan)
    AutoSizeText flipCardAQIinitial = tester.widget(find.byKey(ValueKey("textAQIflipcard")));
    print('Initial aqi is: ${flipCardAQIinitial.data}');

    //change location --> egypt (usually high AQI)
    FlutterFlowPlacePicker myWidget=tester.widget(find.byKey(const ValueKey("PlacePicker_e21y")));
    myWidget.onSelect(const FFPlace(latLng: LatLng_pers(30.03, 31.13)));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey((ValueKey('searchIcon'))));
    await tester.pumpAndSettle(Duration(seconds:10));
    await tester.pumpAndSettle();

    AutoSizeText flipCardAQIend = tester.widget(find.byKey(ValueKey("textAQIflipcard")));
    print('Final aqi is: ${flipCardAQIend.data}');

    expect(flipCardAQIinitial.data,isNot(flipCardAQIend.data));

  });
}