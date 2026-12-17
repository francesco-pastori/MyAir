import 'package:MyAir/backend/schema/user_a_q_i_record.dart';
import 'package:MyAir/flutter_flow/flutter_flow_charts.dart';
import 'package:MyAir/flutter_flow/flutter_flow_choice_chips.dart';
import 'package:MyAir/flutter_flow/flutter_flow_theme.dart';
import 'package:MyAir/flutter_flow/flutter_flow_util.dart';
import 'package:MyAir/flutter_flow/form_field_controller.dart';
import 'package:MyAir/pages/home_page/home_page_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Chart AQI test', (tester) async {
    // Create the widget by telling the tester to build it.
    HomePageModel _model = HomePageModel();
    List<UserAQIRecord> chartUserAQIRecordList = [];

    //await tester.pumpWidget(FlutterFlowGoogleMap(controller: _model.googleMapsController, onTap: (LatLng ) {  },));

    await tester.pumpWidget(MaterialApp(
      home: Material(
        child: Builder(builder: (context) {
          return MediaQuery(
            data: MediaQuery.of(context),
            child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                          Text(
                            'Air quality over time',
                            style: FlutterFlowTheme.of(context)
                                .titleMedium
                                .override(
                                  fontFamily: 'Manrope',
                                  color: FlutterFlowTheme.of(context).indigoDye,
                                  fontSize: 24.0,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 0.0),
                            child: Text(
                              'This graph represents the Air Quality Index (AQI) values measured over the last week.',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context).bodyMedium,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 0.0),
                            child: StreamBuilder<List<UserAQIRecord>>(
                              stream: Stream<List<UserAQIRecord>>.fromIterable([chartUserAQIRecordList]),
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
                                List<UserAQIRecord> chartUserAQIRecordList =
                                    snapshot.data!;
                                return SizedBox(
                                  width: 370.0,
                                  height: 230.0,
                                  child: FlutterFlowLineChart(
                                    key: const ValueKey('lineChart'),
                                    data: [
                                      FFLineChartData(
                                        xData: chartUserAQIRecordList
                                            .map((e) => e.date)
                                            .withoutNulls
                                            .toList()
                                            .take(_model.daysCounter!)
                                            .toList(),
                                        yData: chartUserAQIRecordList
                                            .map((e) => e.aqi)
                                            .toList()
                                            .take(_model.daysCounter!)
                                            .toList(),
                                        settings: LineChartBarData(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          barWidth: 2.0,
                                          isCurved: true,
                                          preventCurveOverShooting: true,
                                          dotData: FlDotData(show: false),
                                          belowBarData: BarAreaData(
                                            show: true,
                                            color: const Color(0x520DCDDD),
                                          ),
                                        ),
                                      )
                                    ],
                                    chartStylingInfo: ChartStylingInfo(
                                      enableTooltip: true,
                                      tooltipBackgroundColor:
                                          FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                      backgroundColor:
                                          FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                      borderColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      borderWidth: 1.0,
                                    ),
                                    axisBounds: const AxisBounds(
                                      minY: -1.0,
                                      maxY: 250.0,
                                    ),
                                    xAxisLabelInfo: const AxisLabelInfo(
                                      title: 'Time',
                                      titleTextStyle: TextStyle(
                                        fontSize: 14.0,
                                      ),
                                    ),
                                    yAxisLabelInfo: const AxisLabelInfo(
                                      title: 'AQI',
                                      titleTextStyle: TextStyle(
                                        fontSize: 14.0,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: Align(
                                  alignment: const AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: const EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    child: FlutterFlowChoiceChips(
                                      options: const [
                                        ChipData('Week'),
                                        ChipData('Month'),
                                        ChipData('All')
                                      ],
                                      onChanged: (val) async {
                                        _model.choiceChipsValue =
                                            val?.first as String;
                                        _model.daysCounter = () {
                                            if (_model.choiceChipsValue ==
                                                'Week') {
                                              return 7;
                                            } else if (_model
                                                    .choiceChipsValue ==
                                                'Month') {
                                              return 30;
                                            } else {
                                              return 365;
                                            }
                                          }();                                        
                                      },
                                      selectedChipStyle: ChipStyle(
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .accent2,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'Manrope',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                        iconColor:
                                            FlutterFlowTheme.of(context).info,
                                        iconSize: 18.0,
                                        elevation: 4.0,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      unselectedChipStyle: ChipStyle(
                                        backgroundColor: const Color(0x3563B0B6),
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'Manrope',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                            ),
                                        iconColor: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        iconSize: 18.0,
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                      ),
                                      chipSpacing: 40.0,
                                      rowSpacing: 16.0,
                                      multiselect: false,
                                      initialized:
                                          _model.choiceChipsValue != null,
                                      alignment: WrapAlignment.spaceEvenly,
                                      controller:
                                          _model.choiceChipsValueController ??=
                                              FormFieldController<List<String>>(
                                        ['Week'],
                                      ),
                                      wrapped: true,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
            ),             
            );
        }),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('lineChart')), findsOne);
    expect(find.byType(FlutterFlowChoiceChips), findsOneWidget);
    expect(find.text('Week'), findsAny);
    expect(find.text('Month'), findsAny);
    expect(find.text('All'), findsAny);
  });
}