import 'package:MyAir/flutter_flow/flutter_flow_google_map.dart';
import 'package:MyAir/flutter_flow/place.dart';
import 'package:MyAir/pages/pollution_map/pollution_map_model.dart';
import 'package:MyAir/pages/pollution_map/pollution_map_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  testWidgets('Pollution map test', (tester) async {
    // Create the widget by telling the tester to build it.
    PollutionMapModel _model = PollutionMapModel();
    LatLng_pers? currentUserLocationValue;
    List<Marker> markers=[];

    void onTap(LatLng latlng) {
      Marker tapMarker = Marker(               
        markerId: const MarkerId('tapMarker'),
        position: LatLng(latlng.latitude, latlng.longitude),                    
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      );
      markers.clear();
      markers.add(tapMarker);
      //tapMarker.consumeTapEvents;
      _model.placePickerValue = FFPlace(
        latLng: LatLng_pers(
          latlng.latitude,
          latlng.longitude,
        )
      );
    }

    //await tester.pumpWidget(FlutterFlowGoogleMap(controller: _model.googleMapsController, onTap: (LatLng ) {  },));

    await tester.pumpWidget(MaterialApp(
      home: Material(
        child: Builder(builder: (context) {
          return MediaQuery(
            data: MediaQuery.of(context),
            child: FlutterFlowGoogleMap(
              key: const ValueKey('pollutionMap'),      
              controller: _model.googleMapsController,
              initialLocation: _model.googleMapsCenter ??=
                    currentUserLocationValue,
              onCameraIdle: _model.placePickerValue.latLng.latitude != 0
                            ? (position) {
                                _model.googleMapsCenter = position;
                              }                      
                            : null,
              markerColor: GoogleMarkerColor.blue,
              mapType: MapType.normal,
              style: GoogleMapStyle.standard,
              initialZoom: 10.0,
              allowInteraction: true,
              allowZoom: true,
              showZoomControls: false,
              showLocation: true,
              showCompass: false,
              showMapToolbar: false,
              showTraffic: false,
              centerMapOnMarkerTap: false,
              onTap: (LatLng latlng){
                Marker tapMarker = Marker(               
                  markerId: const MarkerId('tapMarker'),
                  position: LatLng(latlng.latitude, latlng.longitude),                    
                  icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
                );
                markers.clear();
                markers.add(tapMarker);
                //tapMarker.consumeTapEvents;
                _model.placePickerValue = FFPlace(
                  latLng: LatLng_pers(
                    latlng.latitude,
                    latlng.longitude,
                  )
                );              
              },              
              markers: markers.toSet(),
              ),
          );
        }),
      ),
    ));
    
    await tester.pumpAndSettle();

    expect(find.byKey(ValueKey('pollutionMap')), findsAny);
    
    //await tester.tap(find.byType(FlutterFlowGoogleMap));
    await tester.tap(find.byKey(ValueKey('pollutionMap')));
    await tester.pumpAndSettle();
    int initLen = markers.length;
    onTap(const LatLng(45, 11));
    int finLen = markers.length;
    expect(finLen-initLen, 1);
    double lat = markers.first.position.latitude;
    double lon = markers.first.position.longitude;
    expect(lat, 45);
    expect(lon, 11);
    expect(markers.first.markerId, const MarkerId('tapMarker'));
    expect(_model.placePickerValue.latLng, const LatLng_pers(45, 11));
  });
}