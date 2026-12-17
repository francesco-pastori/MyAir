import 'package:google_maps_flutter/google_maps_flutter.dart';

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_place_picker.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'pollution_map_model.dart';
import 'package:auto_size_text/auto_size_text.dart';
export 'pollution_map_model.dart';
//import '/flutter_flow/lat_lng.dart' as latlng;
export 'package:google_maps_flutter/google_maps_flutter.dart' hide LatLng;
export '/flutter_flow/lat_lng.dart' show LatLng_pers;

class PollutionMapWidget extends StatefulWidget {
  const PollutionMapWidget({super.key});

  @override
  State<PollutionMapWidget> createState() => _PollutionMapWidgetState();
}

class _PollutionMapWidgetState extends State<PollutionMapWidget> {
  late PollutionMapModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng_pers? currentUserLocationValue;
  List<Marker> markers=[];


  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PollutionMapModel());

    getCurrentUserLocation(defaultLocation: const LatLng_pers(45.46, 11.2), cached: true)
        .then((loc) => setState(() => currentUserLocationValue = loc));
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (currentUserLocationValue == null) {
      return Container(
        color: FlutterFlowTheme.of(context).primaryBackground,
        child: Center(
          child: SizedBox(
            width: 20.0,
            height: 20.0,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                FlutterFlowTheme.of(context).indigoDye,
              ),
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () => _model.unfocusNode.canRequestFocus
          ? FocusScope.of(context).requestFocus(_model.unfocusNode)
          : FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              FlutterFlowGoogleMap(
                key: const ValueKey("pollutionMap"),
                controller: _model.googleMapsController,
                onCameraIdle: _model.placePickerValue.latLng.latitude != 0
                    ? (position) {
                        setState(() {
                          _model.googleMapsCenter = position;
                        });
                      }
                    : null,
                initialLocation: _model.googleMapsCenter ??=
                    currentUserLocationValue != null
                        ? currentUserLocationValue!
                        : const LatLng_pers(45.46, 11.2),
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

                  setState(() => _model.placePickerValue = FFPlace(
                      latLng: LatLng_pers(
                        latlng.latitude,
                        latlng.longitude,
                      )));

                },
                markers: markers.toSet(),
              ),
              Align(
                alignment: const AlignmentDirectional(-1.0, -1.0),
                child: PointerInterceptor(
                  intercepting: isWeb,
                  child: Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(8.0, 16.0, 64.0, 0.0),
                    child: FlutterFlowPlacePicker(
                      key: ValueKey('PlacePicker_e21y'),
                      iOSGoogleMapsApiKey:
                          'your_api_key',
                      androidGoogleMapsApiKey:
                          'your_api_key',
                      webGoogleMapsApiKey:
                          'your_api_key',
                      onSelect: (place) async {
                        setState(() => _model.placePickerValue = place);
                        await _model.googleMapsController.future.then(
                              (c) => c.animateCamera(
                            CameraUpdate.newLatLng(
                                _model.placePickerValue.latLng.toGoogleMaps()),
                          ),
                        );
                      },
                      defaultText: 'Select Location',
                      buttonOptions: FFButtonOptions(
                        width: MediaQuery.sizeOf(context).width * 0.6,
                        height: 40.0,
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        textStyle: FlutterFlowTheme.of(context)
                            .titleSmall
                            .override(
                              fontFamily: 'Manrope',
                              color: FlutterFlowTheme.of(context).primaryText,
                            ),
                        elevation: 2.0,
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: const AlignmentDirectional(1.0, -1.0),
                child: PointerInterceptor(
                  intercepting: isWeb,
                  child: Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 86.0, 0.0),
                    child: FlutterFlowIconButton(
                      key: ValueKey('searchIcon'),
                      borderRadius: 20.0,
                      buttonSize: 40.0,
                      fillColor:
                          FlutterFlowTheme.of(context).secondaryBackground,
                      icon: Icon(
                        Icons.search,
                        color: FlutterFlowTheme.of(context).primaryText,
                        size: 24.0,
                      ),
                      onPressed: () async {
                        await _model.googleMapsController.future.then(
                          (c) => c.animateCamera(
                            CameraUpdate.newLatLng(
                                _model.placePickerValue.latLng.toGoogleMaps()),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              Align(
                alignment: const AlignmentDirectional(1.0, 1.0),
                child: PointerInterceptor(
                  intercepting: isWeb,
                  child: Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 24.0),
                    child: Container(
                      width: 300,
                      height: MediaQuery.sizeOf(context).height * 0.1,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).info,
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 4.0,
                            color: Color(0x33000000),
                            offset: Offset(0.0, 2.0),
                          )
                        ],
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      child: Visibility(
                        visible: true,
                        child: FlipCard(
                          key: ValueKey('flipcardmap'),
                          fill: Fill.fillBack,
                          direction: FlipDirection.HORIZONTAL,
                          speed: 400,
                          front: Align(
                            alignment: const AlignmentDirectional(1.0, 1.0),
                            child: FutureBuilder<ApiCallResponse>(
                              future: AirQualityByCoordinatesCall.call(
                                  (_model.placePickerValue.latLng.latitude != 0
                                  ? _model.placePickerValue.latLng.latitude
                                      :  currentUserLocationValue?.latitude),
                                (_model.placePickerValue.latLng.longitude != 0
                                    ? _model.placePickerValue.latLng.longitude
                                    :  currentUserLocationValue?.longitude)
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 20.0,
                                      height: 20.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context)
                                              .indigoDye,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                final containerAirQualityByCoordinatesResponse =
                                    snapshot.data!;
                                String category = valueOrDefault<String>(
                                                AirQualityByCoordinatesCall
                                                    .category(
                                                  containerAirQualityByCoordinatesResponse
                                                      .jsonBody,
                                                ),
                                                'select a location first',
                                              );
                                return Container(
                                  width: double.infinity,
                                  height:double.infinity,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).info,
                                    boxShadow: const [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: Color(0x33000000),
                                        offset: Offset(0.0, 2.0),
                                      )
                                    ],
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsetsDirectional.fromSTEB(
                                            16.0, 8.0, 0.0, 0.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Align(
                                              alignment: const AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: AutoSizeText(
                                                key: const ValueKey("textAQIflipcard"),
                                                minFontSize: 5,
                                                valueOrDefault<String>(
                                                  AirQualityByCoordinatesCall
                                                      .aqiint(
                                                    containerAirQualityByCoordinatesResponse
                                                        .jsonBody,
                                                  )?.toString(),
                                                  '0',
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Manrope',
                                                          /*color: () {
                                                            if (AirQualityByCoordinatesCall
                                                                    .aqiint(
                                                                  containerAirQualityByCoordinatesResponse
                                                                      .jsonBody,
                                                                )! <=
                                                                50) {
                                                              return const Color(
                                                                  0xFF4FDD4D);
                                                            } else if ((AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! >
                                                                    50) &&
                                                                (AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! <=
                                                                    100)) {
                                                              return const Color(
                                                                  0xFFDDD820);
                                                            } else if ((AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! >
                                                                    100) &&
                                                                (AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! <=
                                                                    150)) {
                                                              return const Color(
                                                                  0xFFCD7630);
                                                            } else if ((AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! >
                                                                    150) &&
                                                                (AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! <=
                                                                    200)) {
                                                              return const Color(
                                                                  0xFFC42222);
                                                            } else if ((AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! >
                                                                    200) &&
                                                                (AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! <=
                                                                    300)) {
                                                              return const Color(
                                                                  0xFFA21BBB);
                                                            } else {
                                                              return const Color(
                                                                  0xFF800000);
                                                            }
                                                          }()*/
                                                          color: Colors.black,
                                                          fontSize: 20.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(4.0, 0.0, 4.0, 0.0),
                                              child: AutoSizeText(
                                                minFontSize: 8,
                                                '-',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Manrope',
                                                          /*color: () {
                                                            if (AirQualityByCoordinatesCall
                                                                    .aqiint(
                                                                  containerAirQualityByCoordinatesResponse
                                                                      .jsonBody,
                                                                )! <=
                                                                50) {
                                                              return const Color(
                                                                  0xFF4FDD4D);
                                                            } else if ((AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! >
                                                                    50) &&
                                                                (AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! <=
                                                                    100)) {
                                                              return const Color(
                                                                  0xFFDDD820);
                                                            } else if ((AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! >
                                                                    100) &&
                                                                (AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! <=
                                                                    150)) {
                                                              return const Color(
                                                                  0xFFCD7630);
                                                            } else if ((AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! >
                                                                    150) &&
                                                                (AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! <=
                                                                    200)) {
                                                              return const Color(
                                                                  0xFFC42222);
                                                            } else if ((AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! >
                                                                    200) &&
                                                                (AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      containerAirQualityByCoordinatesResponse
                                                                          .jsonBody,
                                                                    )! <=
                                                                    300)) {
                                                              return const Color(
                                                                  0xFFA21BBB);
                                                            } else {
                                                              return const Color(
                                                                  0xFF800000);
                                                            }
                                                          }()*/
                                                        color: Colors.black,
                                                          fontSize: 20.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                              ),
                                            ),
                                            AutoSizeText(
                                              minFontSize: 8,
                                              category == 'Unhealthy air quality for sensitive groups' ? 'Unhealthy for sensitive groups' : category,                                       
                                              textAlign: TextAlign.center,
                                              maxLines: 2,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .override(
                                                        fontFamily: 'Manrope',
                                                        /*color: () {
                                                          if (AirQualityByCoordinatesCall
                                                                  .aqiint(
                                                                containerAirQualityByCoordinatesResponse
                                                                    .jsonBody,
                                                              )! <=
                                                              50) {
                                                            return const Color(
                                                                0xFF4FDD4D);
                                                          } else if ((AirQualityByCoordinatesCall
                                                                      .aqiint(
                                                                    containerAirQualityByCoordinatesResponse
                                                                        .jsonBody,
                                                                  )! >
                                                                  50) &&
                                                              (AirQualityByCoordinatesCall
                                                                      .aqiint(
                                                                    containerAirQualityByCoordinatesResponse
                                                                        .jsonBody,
                                                                  )! <=
                                                                  100)) {
                                                            return const Color(
                                                                0xFFDDD820);
                                                          } else if ((AirQualityByCoordinatesCall
                                                                      .aqiint(
                                                                    containerAirQualityByCoordinatesResponse
                                                                        .jsonBody,
                                                                  )! >
                                                                  100) &&
                                                              (AirQualityByCoordinatesCall
                                                                      .aqiint(
                                                                    containerAirQualityByCoordinatesResponse
                                                                        .jsonBody,
                                                                  )! <=
                                                                  150)) {
                                                            return const Color(
                                                                0xFFCD7630);
                                                          } else if ((AirQualityByCoordinatesCall
                                                                      .aqiint(
                                                                    containerAirQualityByCoordinatesResponse
                                                                        .jsonBody,
                                                                  )! >
                                                                  150) &&
                                                              (AirQualityByCoordinatesCall
                                                                      .aqiint(
                                                                    containerAirQualityByCoordinatesResponse
                                                                        .jsonBody,
                                                                  )! <=
                                                                  200)) {
                                                            return const Color(
                                                                0xFFC42222);
                                                          } else if ((AirQualityByCoordinatesCall
                                                                      .aqiint(
                                                                    containerAirQualityByCoordinatesResponse
                                                                        .jsonBody,
                                                                  )! >
                                                                  200) &&
                                                              (AirQualityByCoordinatesCall
                                                                      .aqiint(
                                                                    containerAirQualityByCoordinatesResponse
                                                                        .jsonBody,
                                                                  )! <=
                                                                  300)) {
                                                            return const Color(
                                                                0xFFA21BBB);
                                                          } else {
                                                            return const Color(
                                                                0xFF800000);
                                                          }
                                                        }()*/
                                                      color: Colors.black,
                                                        fontSize: 14.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    overflowReplacement: Text('Unhealthy for sensitive groups')
                                            ),
                                          ],
                                        )),
                                        Flexible(
                                          child: Align(
                                            alignment: const AlignmentDirectional(
                                                0.0, 0.0),
                                            child: Padding(
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(
                                                  8.0, 0.0, 8.0, 0.0),
                                              child: ClipRRect(
                                                borderRadius:
                                                BorderRadius.circular(
                                                    0.0),
                                                child: Image.asset(
                                                  'assets/images/pollutionbar.jpg',
                                                  width: double.infinity,
                                                  fit: BoxFit.contain,
                                                  alignment:
                                                  const Alignment(0.0, 0.0),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ]
                                    )
                                );
                              },
                            ),
                          ),
                          back: Align(
                            alignment: const AlignmentDirectional(1.0, 1.0),
                            child: FutureBuilder<ApiCallResponse>(
                              future: AirQualityByCoordinatesCall.call(
                                  (_model.placePickerValue.latLng.latitude != 0
                                      ? _model.placePickerValue.latLng.latitude
                                      :  currentUserLocationValue?.latitude),
                                  (_model.placePickerValue.latLng.longitude != 0
                                      ? _model.placePickerValue.latLng.longitude
                                      :  currentUserLocationValue?.longitude)
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 20.0,
                                      height: 20.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context)
                                              .indigoDye,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                final containerAirQualityByCoordinatesResponse =
                                    snapshot.data!;
                                return Container(
                                  width: double.infinity,
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.1,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).info,
                                    boxShadow: const [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: Color(0x33000000),
                                        offset: Offset(0.0, 2.0),
                                      )
                                    ],
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  child: Align(
                                    alignment: const AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: const EdgeInsetsDirectional.fromSTEB(
                                          8.0, 8.0, 8.0, 8.0),
                                      child: AutoSizeText(
                                        minFontSize: 8,
                                        valueOrDefault<String>(
                                          AirQualityByCoordinatesCall.hr1(
                                            containerAirQualityByCoordinatesResponse
                                                .jsonBody,
                                          ),
                                          'information not available',
                                        ),
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'Manrope',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .black,
                                              fontSize: 14.0,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
