import 'package:MyAir/flutter_flow/flutter_flow_place_picker.dart';
import 'package:MyAir/flutter_flow/lat_lng.dart';
import 'package:MyAir/flutter_flow/place.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:MyAir/main.dart' as app;

void main() {

  testWidgets('navbarDiary', (WidgetTester tester) async {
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

    //go to diary page
    await tester.tap(find.byKey(ValueKey("NavBarDiary")));
    await tester.pumpAndSettle();
    //verify there is the default month calendar
    expect(find.byKey(ValueKey('monthCalendar')), findsOneWidget);

    //switch from month to week visualization
    await tester.tap(find.byKey(ValueKey('switchToWeek')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('weekCalendar')), findsOneWidget);

    //switch from week to month visualization
    await tester.tap(find.byKey(ValueKey('switchToMonth')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('monthCalendar')), findsOneWidget);


  //select placepicker and set the city (Il Cairo - egypt)
    FlutterFlowPlacePicker myWidget=tester.widget(find.byKey(const ValueKey("PlacePickerDiaryMonth")));
    myWidget.onSelect(const FFPlace(latLng: LatLng_pers(30.03, 31.13), name: 'Cairo', address: 'Cairo, Egypt', city: 'Cairo', state: 'Cairo', country: 'Egypt', zipCode: '12345'));
    await tester.pumpAndSettle();

    //tap add city button
    await tester.tap(find.byKey(ValueKey("AddCityDiaryMonth")));
    await tester.pumpAndSettle();
    await tester.pumpAndSettle(Duration(seconds: 5));

  //scroll to yes button
    await tester.scrollUntilVisible(find.byKey(const ValueKey('YesDiaryMonth')), 100, scrollable: find.bySubtype<Scrollable>().first);
    await tester.pumpAndSettle();

    //tap again because it's null
    await tester.tap(find.byKey(ValueKey("AddCityDiaryMonth")));
    await tester.pumpAndSettle();

    //tap yes to add the city
    await tester.tap(find.byKey(ValueKey('YesDiaryMonth')));
    await tester.pumpAndSettle();

    expect(find.text("Cairo"), findsOneWidget);
    //-------------------------------------
    //switch from month to week visualization
    await tester.tap(find.byKey(ValueKey('switchToWeek')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('weekCalendar')), findsOneWidget);

    //select placepicker and set the city (Il Cairo - egypt)
    FlutterFlowPlacePicker myWidget2=tester.widget(find.byKey(const ValueKey("PlacePickerDiaryWeek")));
    myWidget2.onSelect(const FFPlace(latLng: LatLng_pers(45.46, 9.18), name: 'Milan', address: 'Milan, Italy', city: 'Milan', state: 'Milan', country: 'Italy', zipCode: '12345'));
    await tester.pumpAndSettle();

    //tap add city button
    await tester.tap(find.byKey(ValueKey("AddCityDiaryWeek")));
    await tester.pumpAndSettle();
    await tester.pumpAndSettle(Duration(seconds: 5));

    //scroll to yes button
    await tester.scrollUntilVisible(find.byKey(const ValueKey('YesDiaryWeek')), 100, scrollable: find.bySubtype<Scrollable>().first);
    await tester.pumpAndSettle();

    //tap again because it's null
    await tester.tap(find.byKey(ValueKey("AddCityDiaryWeek")));
    await tester.pumpAndSettle();

    //tap yes to add the city
    await tester.tap(find.byKey(ValueKey('YesDiaryWeek')));
    await tester.pumpAndSettle();

    expect(find.text("Milan"), findsOneWidget);
  });
}