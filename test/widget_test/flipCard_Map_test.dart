import 'package:MyAir/flutter_flow/flutter_flow_theme.dart';
import 'package:MyAir/flutter_flow/flutter_flow_util.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AirQualityByCoordinatesCall {
  static Future<LatLng> call() async {
    return const LatLng(45.46, 11.2);
  }

  static String category() {
    return 'category';
  }

  static String hr1() {
    return '';
  }

}

void main() {
  testWidgets('Flip card test', (tester) async {
    // Create the widget by telling the tester to build it.

    //await tester.pumpWidget(FlutterFlowGoogleMap(controller: _model.googleMapsController, onTap: (LatLng ) {  },));

    await tester.pumpWidget(MaterialApp(
      home: Material(
        child: Builder(builder: (context) {
          return MediaQuery(
            data: MediaQuery.of(context),
                        child: FlipCard(
                          key: ValueKey('flipcardmap'),
                          fill: Fill.fillBack,
                          direction: FlipDirection.HORIZONTAL,
                          speed: 400,
                          front: Align(
                            key: ValueKey('front'),
                            alignment: const AlignmentDirectional(1.0, 1.0),
                            child: FutureBuilder<LatLng>(
                              future: AirQualityByCoordinatesCall.call(),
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
                                                minFontSize: 8,                                                                                              
                                                  'Default AQI',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Manrope',                                                          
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
                                                        color: Colors.black,
                                                          fontSize: 20.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                              ),
                                            ),
                                            AutoSizeText(
                                              minFontSize: 8,
                                              valueOrDefault<String>(
                                                AirQualityByCoordinatesCall
                                                    .category(),
                                                'select a location first',
                                              ),
                                              textAlign: TextAlign.center,
                                              maxLines: 2,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily: 'Manrope',                                                        
                                                      color: Colors.black,
                                                        fontSize: 14.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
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
                            key: ValueKey('back'),
                            alignment: const AlignmentDirectional(1.0, 1.0),
                            child: FutureBuilder<LatLng>(
                              future: AirQualityByCoordinatesCall.call(),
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
                                          AirQualityByCoordinatesCall.hr1(),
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
                        );
        }),
      ),
    ));

    expect(find.byKey(ValueKey('flipcardmap')), findsOneWidget);
    expect(find.byKey(ValueKey('front')), findsOneWidget);

    expect(find.byKey(ValueKey('back')), findsOneWidget);

    expect(find.byType(FutureBuilder<LatLng>), findsNWidgets(2));

    //expect(find.byType(AutoSizeText), findsAny);
  });
}