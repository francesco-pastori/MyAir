import 'package:MyAir/flutter_flow/flutter_flow_charts.dart';
import 'package:MyAir/flutter_flow/lat_lng.dart';
import 'package:MyAir/flutter_flow/place.dart';
import 'package:expandable/expandable.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:MyAir/main.dart' as app;
import 'package:mockito/mockito.dart';
import 'package:MyAir/pages/home_page/home_page_model.dart';
import 'package:MyAir/pages/home_page/home_page_widget.dart';
import 'package:MyAir/flutter_flow/flutter_flow_place_picker.dart';

// Mock Google Place Picker
class MockPlacePicker extends Mock {
Future<HomePageModel> selectPlace() async {
    // Simulate selecting a place
    late HomePageModel _model;
    _model = HomePageModel();
    _model.placePickerValue = const FFPlace(
      latLng: LatLng_pers(45.4642, 9.1900),
      name: 'Milan',
      address: 'Milan, Italy',
      city: 'Milan',
      state: 'Lombardy',
      country: 'Italy',
      zipCode: '20100',
    );
    return _model;
  }
}

void main() {

  testWidgets('log in and check home page widgets',
      (tester) async {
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

    // Verify that we're on the home page after successful sign-in
    expect(find.text('Average Air Quality'), findsWidgets);
    expect(find.text('Air quality over time'), findsOneWidget);
    expect(find.text('Saved locations'), findsOneWidget);

    expect(find.byType(Container), findsAtLeastNWidgets(3));
    expect(find.byType(ExpandablePanel), findsOneWidget);
    expect(find.byType(FlutterFlowLineChart), findsOneWidget);
    expect(find.byType(PageView), findsOneWidget);

    expect(find.byKey(const ValueKey("placepickerHomePage")), findsOneWidget);

    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.byKey(const ValueKey('buttonAddCity')), 100, scrollable: find.bySubtype<Scrollable>().first);
    await tester.pumpAndSettle();

    FlutterFlowPlacePicker myWidget = tester.widget(find.byKey(const ValueKey("placepickerHomePage")));
    myWidget.onSelect(const FFPlace(latLng: LatLng_pers(30.03, 31.13), name: 'Cairo', address: 'Cairo, Egypt', city: 'Cairo', state: 'Cairo', country: 'Egypt', zipCode: '12345'));    
    await tester.pumpAndSettle();
    
    await tester.tap(find.byKey(const ValueKey("buttonAddCity")));
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey("flipCardKey")), findsAny);
    //await tester.drag(find.byKey(const ValueKey("flipCardKey")), const Offset(-100, 0));
    expect(find.text('Cairo'), findsOneWidget);    
  }); 

}

