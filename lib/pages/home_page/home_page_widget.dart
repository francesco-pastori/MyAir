import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_place_picker.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flip_card/flip_card.dart';
import 'package:MyAir/services/local_notification_service.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'home_page_model.dart';
export 'home_page_model.dart';
export 'home_page_widget.dart';

LocalNotificationService notificationService = LocalNotificationService();

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget> {
  late HomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomePageModel());

    _model.expandableController = ExpandableController(initialExpanded: false);
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));

    notificationService.initialize();
    if(FFAppState().notifications) notificationService.scheduleDailyNotification();
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () => _model.unfocusNode.canRequestFocus
          ? FocusScope.of(context).requestFocus(_model.unfocusNode)
          : FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        floatingActionButton: Visibility(
          visible: FFAppState().floatingChatIcon,
          child: FloatingActionButton(
            onPressed: () async {
              context.pushNamed(
                'chat_ai_Screen',
                extra: <String, dynamic>{
                  kTransitionInfoKey: const TransitionInfo(
                    hasTransition: true,
                    transitionType: PageTransitionType.bottomToTop,
                    duration: Duration(milliseconds: 500),
                  ),
                },
              );
            },
            backgroundColor: FlutterFlowTheme.of(context).indigoDye,
            elevation: 8.0,
            child: Icon(
              Icons.wechat_sharp,
              color: FlutterFlowTheme.of(context).info,
              size: 24.0,
            ),
          ),
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(   
            key: const ValueKey('scrollable'),         
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: const AlignmentDirectional(0.0, -1.0),
                  child: Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/images/AIR_QUALITY__3_-removebg-preview.png',
                        width: 100.0,
                        height: 100.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 16.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primaryBackground,
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 4.0,
                          color: Color(0x33000000),
                          offset: Offset(0.0, 2.0),
                        )
                      ],
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                    child: Container(
                      width: double.infinity,
                      color: const Color(0x00000000),
                      child: ExpandableNotifier(
                        controller: _model.expandableController,
                        child: ExpandablePanel(
                          header: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                28.0, 0.0, 8.0, 0.0),
                            child: Text(
                              'Average Air Quality',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .displaySmall
                                  .override(
                                    fontFamily: 'Urbanist',
                                    color:
                                        FlutterFlowTheme.of(context).indigoDye,
                                    fontSize: 30.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                          collapsed: Align(
                            alignment: const AlignmentDirectional(0.0, -1.0),
                            child: Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  16.0, 16.0, 16.0, 16.0),
                              child: StreamBuilder<List<UserAQIRecord>>(
                                stream: queryUserAQIRecord(
                                  queryBuilder: (userAQIRecord) =>
                                      userAQIRecord.where(
                                    'uid',
                                    isEqualTo: currentUserReference,
                                  ),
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
                                  List<UserAQIRecord>
                                      containerUserAQIRecordList =
                                      snapshot.data!;
                                  List<int> aqiValues = [];
                                  for (var element in containerUserAQIRecordList) {aqiValues.add(int.parse(element.aqi));}
                                   aqiValues.isNotEmpty ? _model.averageAQI = aqiValues.reduce((a, b) => a+b)/aqiValues.length : _model.averageAQI=0;
                                   currentUserDocument?.reference.update({'AQIaverage': _model.averageAQI?.toInt()});
                                  return Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                      borderRadius: BorderRadius.circular(24.0),
                                      border: Border.all(
                                        color: const Color(0x00FFFFFF),
                                        width: 2.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsetsDirectional.fromSTEB(
                                          16.0, 16.0, 16.0, 16.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 8.0, 0.0, 8.0),
                                            child: AuthUserStreamWidget(
                                              builder: (context) => Text(
                                                () {
                                                  if (valueOrDefault(
                                                          _model.averageAQI?.toInt(),
                                                          0) <=
                                                      50) {
                                                    return 'GOOD';
                                                  } else if ((valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) >
                                                          50) &&
                                                      (valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) <=
                                                          100)) {
                                                    return 'MODERATE';
                                                  } else if ((valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) >
                                                          100) &&
                                                      (valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) <=
                                                          150)) {
                                                    return 'UNHEALTHY for SENSITIVE GROUPS';
                                                  } else if ((valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) >
                                                          150) &&
                                                      (valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) <=
                                                          200)) {
                                                    return 'UNHEALTHY';
                                                  } else if ((valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) >
                                                          200) &&
                                                      (valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) <=
                                                          300)) {
                                                    return 'VERY UNHEALTHY';
                                                  } else {
                                                    return 'HAZARDOUS';
                                                  }
                                                }(),
                                                textAlign: TextAlign.center,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineLarge
                                                        .override(
                                                          fontFamily:
                                                              'Urbanist',
                                                          color: () {
                                                            if (valueOrDefault(
                                                                    _model.averageAQI?.toInt(),
                                                                    0) <=
                                                                50) {
                                                              return const Color(
                                                                  0xFF4FDD4D);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    50) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    100)) {
                                                              return const Color(
                                                                  0xFFDDD820);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    100) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    150)) {
                                                              return const Color(
                                                                  0xFFCD7630);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    150) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    200)) {
                                                              return const Color(
                                                                  0xFFC42222);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    200) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    300)) {
                                                              return const Color(
                                                                  0xFFA21BBB);
                                                            } else {
                                                              return const Color(
                                                                  0xFF800000);
                                                            }
                                                          }(),
                                                          fontSize: 40.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 8.0),
                                            child: AuthUserStreamWidget(
                                              builder: (context) => Container(
                                                width: 120.0,
                                                height: 120.0,
                                                clipBehavior: Clip.antiAlias,
                                                decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                ),
                                                child: CachedNetworkImage(
                                                  fadeInDuration: const Duration(
                                                      milliseconds: 500),
                                                  fadeOutDuration: const Duration(
                                                      milliseconds: 500),
                                                  imageUrl: () {
                                                    if (valueOrDefault(
                                                            _model.averageAQI?.toInt(),
                                                            0) <=
                                                        50) {
                                                      return FFAppConstants
                                                          .good;
                                                    } else if ((valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) >
                                                            50) &&
                                                        (valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) <=
                                                            100)) {
                                                      return FFAppConstants
                                                          .moderate;
                                                    } else if ((valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) >
                                                            100) &&
                                                        (valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) <=
                                                            150)) {
                                                      return FFAppConstants
                                                          .unhealtyforsg;
                                                    } else if ((valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) >
                                                            150) &&
                                                        (valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) <=
                                                            200)) {
                                                      return FFAppConstants
                                                          .unhealthy;
                                                    } else if ((valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) >
                                                            200) &&
                                                        (valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) <=
                                                            300)) {
                                                      return FFAppConstants
                                                          .veryunhealthy;
                                                    } else {
                                                      return FFAppConstants
                                                          .hazard;
                                                    }
                                                  }(),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 16.0),
                                            child: AuthUserStreamWidget(
                                              builder: (context) => Text(
                                                valueOrDefault(
                                                        _model.averageAQI?.toInt(),
                                                        0)
                                                    .toString(),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Manrope',
                                                          color: () {
                                                            if (valueOrDefault(
                                                                    _model.averageAQI?.toInt(),
                                                                    0) <=
                                                                50) {
                                                              return const Color(
                                                                  0xFF4FDD4D);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    50) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    100)) {
                                                              return const Color(
                                                                  0xFFDDD820);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    100) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    150)) {
                                                              return const Color(
                                                                  0xFFCD7630);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    150) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    200)) {
                                                              return const Color(
                                                                  0xFFC42222);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    200) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    300)) {
                                                              return const Color(
                                                                  0xFFA21BBB);
                                                            } else {
                                                              return const Color(
                                                                  0xFF800000);
                                                            }
                                                          }(),
                                                          fontSize: 30.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          expanded: Align(
                            alignment: const AlignmentDirectional(0.0, -1.0),
                            child: Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  16.0, 16.0, 16.0, 16.0),
                              child: StreamBuilder<List<UserAQIRecord>>(
                                stream: queryUserAQIRecord(
                                  queryBuilder: (userAQIRecord) =>
                                      userAQIRecord.where(
                                    'uid',
                                    isEqualTo: currentUserReference,
                                  ),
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
                                  List<UserAQIRecord>
                                      containerUserAQIRecordList =
                                      snapshot.data!;                                  
                                  List<int> aqiValues = [];
                                  for (var element in containerUserAQIRecordList) {aqiValues.add(int.parse(element.aqi));}
                                   aqiValues.isNotEmpty ? _model.averageAQI = aqiValues.reduce((a, b) => a+b)/aqiValues.length : _model.averageAQI=0;
                                  List<double> pm25Values = [];
                                  for (var el in containerUserAQIRecordList) {
                                    if (el.pm25.isNotEmpty) {
                                      pm25Values.add(double.parse(el.pm25));                                      
                                    }
                                  }
                                  _model.averagePM25 = pm25Values.isNotEmpty
                                      ? pm25Values.reduce((a, b) => a + b) / pm25Values.length
                                      : 0;                                               
                                  List<double> pm10Values = [];
                                  for (var el in containerUserAQIRecordList) {
                                    if (el.pm10.isNotEmpty) {
                                      pm10Values.add(double.parse(el.pm10));                                      
                                    }
                                  }
                                  _model.averagePM10 = pm10Values.isNotEmpty
                                      ? pm10Values.reduce((a, b) => a + b) / pm10Values.length
                                      : 0;
                                  List<double> O3Values = [];
                                  for (var el in containerUserAQIRecordList) {
                                    if (el.o3.isNotEmpty) {
                                      O3Values.add(double.parse(el.o3));                                      
                                    }
                                  }
                                  _model.averageO3 = O3Values.isNotEmpty
                                      ? O3Values.reduce((a, b) => a + b) / O3Values.length
                                      : 0;
                                  List<double> SO2Values = [];
                                  for (var el in containerUserAQIRecordList) {
                                    if (el.so2.isNotEmpty) {
                                      SO2Values.add(double.parse(el.so2));                                      
                                    }
                                  }
                                  _model.averageSO2 = SO2Values.isNotEmpty
                                      ? SO2Values.reduce((a, b) => a + b) / SO2Values.length
                                      : 0;
                                  List<double> NO2Values = [];
                                  for (var el in containerUserAQIRecordList) {
                                    if (el.no2.isNotEmpty) {
                                      NO2Values.add(double.parse(el.no2));                                      
                                    }
                                  }
                                  _model.averageNO2 = NO2Values.isNotEmpty
                                      ? NO2Values.reduce((a, b) => a + b) / NO2Values.length
                                      : 0;
                                  List<double> COValues = [];
                                  for (var el in containerUserAQIRecordList) {
                                    if (el.co.isNotEmpty) {
                                      COValues.add(double.parse(el.co));                                      
                                    }
                                  }
                                  _model.averageCO = COValues.isNotEmpty
                                      ? COValues.reduce((a, b) => a + b) / COValues.length
                                      : 0;
                                  return AnimatedContainer(
                                    duration: const Duration(milliseconds: 100),
                                    curve: Curves.bounceOut,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .primaryBackground,
                                      borderRadius: BorderRadius.circular(0.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .primaryBackground,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsetsDirectional.fromSTEB(
                                          16.0, 16.0, 16.0, 16.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 8.0, 0.0, 8.0),
                                            child: AuthUserStreamWidget(
                                              builder: (context) => Text(
                                                () {
                                                  if (valueOrDefault(
                                                          _model.averageAQI?.toInt(),
                                                          0) <=
                                                      50) {
                                                    return 'GOOD';
                                                  } else if ((valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) >
                                                          50) &&
                                                      (valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) <=
                                                          100)) {
                                                    return 'MODERATE';
                                                  } else if ((valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) >
                                                          100) &&
                                                      (valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) <=
                                                          150)) {
                                                    return 'UNHEALTHY for SENSITIVE GROUPS';
                                                  } else if ((valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) >
                                                          150) &&
                                                      (valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) <=
                                                          200)) {
                                                    return 'UNHEALTHY';
                                                  } else if ((valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) >
                                                          200) &&
                                                      (valueOrDefault(
                                                              _model.averageAQI?.toInt(),
                                                              0) <=
                                                          300)) {
                                                    return 'VERY UNHEALTHY';
                                                  } else {
                                                    return 'HAZARDOUS';
                                                  }
                                                }(),
                                                textAlign: TextAlign.center,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .displayLarge
                                                        .override(
                                                          fontFamily:
                                                              'Urbanist',
                                                          color: () {
                                                            if (valueOrDefault(
                                                                    _model.averageAQI?.toInt(),
                                                                    0) <=
                                                                50) {
                                                              return const Color(
                                                                  0xFF4FDD4D);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    50) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    100)) {
                                                              return const Color(
                                                                  0xFFDDD820);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    100) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    150)) {
                                                              return const Color(
                                                                  0xFFCD7630);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    150) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    200)) {
                                                              return const Color(
                                                                  0xFFC42222);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    200) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    300)) {
                                                              return const Color(
                                                                  0xFFA21BBB);
                                                            } else {
                                                              return const Color(
                                                                  0xFF800000);
                                                            }
                                                          }(),
                                                          fontSize: 40.0,
                                                        ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 8.0),
                                            child: AuthUserStreamWidget(
                                              builder: (context) => Container(
                                                width: 120.0,
                                                height: 120.0,
                                                clipBehavior: Clip.antiAlias,
                                                decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                ),
                                                child: CachedNetworkImage(
                                                  fadeInDuration: const Duration(
                                                      milliseconds: 500),
                                                  fadeOutDuration: const Duration(
                                                      milliseconds: 500),
                                                  imageUrl: () {
                                                    if (valueOrDefault(
                                                            _model.averageAQI?.toInt(),
                                                            0) <=
                                                        50) {
                                                      return FFAppConstants
                                                          .good;
                                                    } else if ((valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) >
                                                            50) &&
                                                        (valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) <=
                                                            100)) {
                                                      return FFAppConstants
                                                          .moderate;
                                                    } else if ((valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) >
                                                            100) &&
                                                        (valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) <=
                                                            150)) {
                                                      return FFAppConstants
                                                          .unhealtyforsg;
                                                    } else if ((valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) >
                                                            150) &&
                                                        (valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) <=
                                                            200)) {
                                                      return FFAppConstants
                                                          .unhealthy;
                                                    } else if ((valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) >
                                                            200) &&
                                                        (valueOrDefault(
                                                                _model.averageAQI?.toInt(),
                                                                0) <=
                                                            300)) {
                                                      return FFAppConstants
                                                          .veryunhealthy;
                                                    } else {
                                                      return FFAppConstants
                                                          .hazard;
                                                    }
                                                  }(),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 16.0),
                                            child: AuthUserStreamWidget(
                                              builder: (context) => Text(
                                                valueOrDefault(
                                                        _model.averageAQI?.toInt(),
                                                        0)
                                                    .toString(),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'Manrope',
                                                          color: () {
                                                            if (valueOrDefault(
                                                                    _model.averageAQI?.toInt(),
                                                                    0) <=
                                                                50) {
                                                              return const Color(
                                                                  0xFF4FDD4D);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    50) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    100)) {
                                                              return const Color(
                                                                  0xFFDDD820);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    100) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    150)) {
                                                              return const Color(
                                                                  0xFFCD7630);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    150) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    200)) {
                                                              return const Color(
                                                                  0xFFC42222);
                                                            } else if ((valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) >
                                                                    200) &&
                                                                (valueOrDefault(
                                                                        _model.averageAQI?.toInt(),
                                                                        0) <=
                                                                    300)) {
                                                              return const Color(
                                                                  0xFFA21BBB);
                                                            } else {
                                                              return const Color(
                                                                  0xFF800000);
                                                            }
                                                          }(),
                                                          fontSize: 30.0,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                              ),
                                            ),
                                          ),
                                          MouseRegion(
                                            opaque: false,
                                            cursor: MouseCursor.defer,
                                            onEnter: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered1 = true);
                                              ScaffoldMessenger.of(context)
                                                  .clearSnackBars();
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Particulate Matter: PM is a mixture of solid particles and liquid droplets made up of hundreds of different chemicals. PM10 are inhalable particles, with diameters generally of 2.5 µm and smaller.',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
                                                    ),
                                                  ),
                                                  duration: const Duration(
                                                      milliseconds: 5000),
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .button,
                                                ),
                                              );
                                            }),
                                            onExit: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered1 = false);
                                            }),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'PM2.5:',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineSmall,
                                                ),
                                                AuthUserStreamWidget(
                                                  builder: (context) => Text(
                                                    valueOrDefault<String>(
                                                      valueOrDefault(
                                                              _model.averagePM25?.toInt(),
                                                              0)
                                                          .toString(),
                                                      '0',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Manrope',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          MouseRegion(
                                            opaque: false,
                                            cursor: MouseCursor.defer,
                                            onEnter: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered2 = true);
                                              ScaffoldMessenger.of(context)
                                                  .clearSnackBars();
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Particulate Matter: PM is a mixture of solid particles and liquid droplets made up of hundreds of different chemicals. PM10 are inhalable particles, with diameters generally of 10 µm and smaller.',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
                                                    ),
                                                  ),
                                                  duration: const Duration(
                                                      milliseconds: 5000),
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .button,
                                                ),
                                              );
                                            }),
                                            onExit: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered2 = false);
                                            }),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'PM10:',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineSmall,
                                                ),
                                                AuthUserStreamWidget(
                                                  builder: (context) => Text(
                                                    valueOrDefault<String>(
                                                      valueOrDefault(
                                                              _model.averagePM10?.toInt(),
                                                              0)
                                                          .toString(),
                                                      '0',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Manrope',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          MouseRegion(
                                            opaque: false,
                                            cursor: MouseCursor.defer,
                                            onEnter: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered3 = true);
                                              ScaffoldMessenger.of(context)
                                                  .clearSnackBars();
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Sulfur Dioxide:  SO2 largely comes from burning fossil fuels (coal and oil) by power plants and other industrial facilities and from burning diesel fuel in vehicles.',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
                                                    ),
                                                  ),
                                                  duration: const Duration(
                                                      milliseconds: 4000),
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .button,
                                                ),
                                              );
                                            }),
                                            onExit: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered3 = false);
                                            }),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'SO2:',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineSmall,
                                                ),
                                                AuthUserStreamWidget(
                                                  builder: (context) => Text(
                                                    valueOrDefault<String>(
                                                      valueOrDefault(
                                                              _model.averageSO2?.toInt(),
                                                              0)
                                                          .toString(),
                                                      '0',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Manrope',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          MouseRegion(
                                            opaque: false,
                                            cursor: MouseCursor.defer,
                                            onEnter: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered4 = true);
                                              ScaffoldMessenger.of(context)
                                                  .clearSnackBars();
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Ozone: O3 is a gas composed of three atoms of oxygen. Ozone occurs both in the upper atmosphere and at ground level. In the upper atmosphere, O3 shields us from the sun’s harmful ultraviolet rays, but at ground level, it is a harmful air pollutant and is the main ingredient in “smog.”',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
                                                    ),
                                                  ),
                                                  duration: const Duration(
                                                      milliseconds: 4000),
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .button,
                                                ),
                                              );
                                            }),
                                            onExit: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered4 = false);
                                            }),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'O3:',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineSmall,
                                                ),
                                                AuthUserStreamWidget(
                                                  builder: (context) => Text(
                                                    valueOrDefault<String>(
                                                      valueOrDefault(
                                                              _model.averageO3?.toInt(),
                                                              0)
                                                          .toString(),
                                                      '0',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Manrope',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          MouseRegion(
                                            opaque: false,
                                            cursor: MouseCursor.defer,
                                            onEnter: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered5 = true);
                                              ScaffoldMessenger.of(context)
                                                  .clearSnackBars();
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Nitrogen Dioxide: NO2 is one of a group of highly reactive gases known as nitrogen oxides (NOx). When NOx and certain volatile organic compounds chemically react in the presence of strong sunlight, they form ozone or “smog.” NO2 primarily is a result of burning fuels in utility and industrial boilers as well as automobiles and trucks.',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
                                                    ),
                                                  ),
                                                  duration: const Duration(
                                                      milliseconds: 4000),
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .button,
                                                ),
                                              );
                                            }),
                                            onExit: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered5 = false);
                                            }),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'NO2:',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineSmall,
                                                ),
                                                AuthUserStreamWidget(
                                                  builder: (context) => Text(
                                                    valueOrDefault<String>(
                                                      valueOrDefault(
                                                              _model.averageNO2?.toInt(),
                                                              0)
                                                          .toString(),
                                                      '0',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Manrope',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          MouseRegion(
                                            opaque: false,
                                            cursor: MouseCursor.defer,
                                            onEnter: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered6 = true);
                                              ScaffoldMessenger.of(context)
                                                  .clearSnackBars();
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Carbon Monoxide: CO is an odorless gas that can come from incomplete combustion of fossil fuels in boilers and engines, but primarily as a result of automobiles, trucks and buses.',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
                                                    ),
                                                  ),
                                                  duration: const Duration(
                                                      milliseconds: 5000),
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .button,
                                                ),
                                              );
                                            }),
                                            onExit: ((event) async {
                                              setState(() => _model
                                                  .mouseRegionHovered6 = false);
                                            }),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  'CO:',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .headlineSmall,
                                                ),
                                                AuthUserStreamWidget(
                                                  builder: (context) => Text(
                                                    valueOrDefault<String>(
                                                      valueOrDefault(
                                                              _model.averageCO?.toInt(),
                                                              0)
                                                          .toString(),
                                                      '0',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily: 'Manrope',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          theme: ExpandableThemeData(
                            tapHeaderToExpand: true,
                            tapBodyToExpand: false,
                            tapBodyToCollapse: false,
                            headerAlignment:
                                ExpandablePanelHeaderAlignment.center,
                            hasIcon: true,
                            iconColor: FlutterFlowTheme.of(context).primaryText,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 16.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primaryBackground,
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 4.0,
                          color: Color(0x33000000),
                          offset: Offset(0.0, 2.0),
                        )
                      ],
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                          16.0, 16.0, 16.0, 16.0),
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
                              'This graph represents the Air Quality Index (AQI) values measured over a period of time.',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context).bodyMedium,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 0.0),
                            child: StreamBuilder<List<UserAQIRecord>>(
                              stream: queryUserAQIRecord(
                                queryBuilder: (userAQIRecord) => userAQIRecord
                                .where(
                                      'uid',
                                      isEqualTo: currentUserReference,
                                    ).orderBy('date', descending: true),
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
                                List<UserAQIRecord> chartUserAQIRecordList =
                                    snapshot.data!;
                                return SizedBox(
                                  width: 370.0,
                                  height: 230.0,
                                  child: FlutterFlowLineChart(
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
                                        setState(() => _model.choiceChipsValue =
                                            val?.first as String);
                                        setState(() {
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
                                        });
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
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primaryBackground,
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
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              0.0, 16.0, 0.0, 8.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Align(
                                alignment: const AlignmentDirectional(0.0, 0.0),
                                child: Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  child: Text(
                                    'Saved locations',
                                    textAlign: TextAlign.start,
                                    style: FlutterFlowTheme.of(context)
                                        .displaySmall
                                        .override(
                                          fontFamily: 'Urbanist',
                                          color: FlutterFlowTheme.of(context)
                                              .indigoDye,
                                          fontSize: 24.0,
                                        ),
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.favorite,
                                color: FlutterFlowTheme.of(context).tertiary,
                                size: 24.0,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: MediaQuery.sizeOf(context).height * 0.18,
                          decoration: const BoxDecoration(),
                          child: StreamBuilder<List<UserCitiesRecord>>(
                            stream: queryUserCitiesRecord(
                              queryBuilder: (userCitiesRecord) =>
                                  userCitiesRecord.where(
                                'uid',
                                isEqualTo: currentUserReference,
                              ),
                            ),
                            builder: (context, snapshot) {
                              // Customize what your widget looks like when it's loading.
                              if (!snapshot.hasData) {
                                return Center(
                                  child: SizedBox(
                                    width: 20.0,
                                    height: 20.0,
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        FlutterFlowTheme.of(context).indigoDye,
                                      ),
                                    ),
                                  ),
                                );
                              }
                              List<UserCitiesRecord>
                                  pageViewUserCitiesRecordList = snapshot.data!;
                              if (pageViewUserCitiesRecordList.isEmpty) {
                                return Image.asset(
                                  key: const ValueKey('PageView_rsqp'),
                                  'assets/images/A-Illustration-Vector-City-Background-Graphics-3644670-1-580x348.jpg',
                                );
                              }
                              return SizedBox(
                                width: double.infinity,
                                child: Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 40.0),
                                      child: PageView.builder(
                                        key: const ValueKey('pageViewKey'),
                                        controller: _model
                                                .pageViewController ??=
                                            PageController(
                                                initialPage: min(
                                                    0,
                                                    pageViewUserCitiesRecordList
                                                            .length -
                                                        1)),
                                        scrollDirection: Axis.horizontal,
                                        itemCount:
                                            pageViewUserCitiesRecordList.length,
                                        itemBuilder: (context, pageViewIndex) {
                                          final pageViewUserCitiesRecord =
                                              pageViewUserCitiesRecordList[
                                                  pageViewIndex];
                                          return FlipCard(
                                            key: const ValueKey('flipCardKey'),
                                            fill: Fill.fillBack,
                                            direction: FlipDirection.HORIZONTAL,
                                            speed: 400,
                                            front: Padding(
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              child: Container(
                                                width: double.infinity,
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.05,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                  image: DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: Image.asset(
                                                      Theme.of(context)
                                                                  .brightness ==
                                                              Brightness.dark
                                                          ? 'assets/images/A-Illustration-Vector-City-Background-Graphics-3644670-1-580x348.jpg'
                                                          : 'assets/images/istockphoto-1266832146-612x612.jpg',
                                                    ).image,
                                                  ),
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      blurRadius: 3.0,
                                                      color: Color(0x33000000),
                                                      offset: Offset(0.0, 1.0),
                                                    )
                                                  ],
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          24.0),
                                                ),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .stretch,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(12.0),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Text(
                                                            pageViewUserCitiesRecord
                                                                .savedCity,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'Manrope',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  fontSize:
                                                                      26.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        0.0,
                                                                        16.0,
                                                                        0.0),
                                                            child: FutureBuilder<
                                                                ApiCallResponse>(
                                                              future:
                                                                  AirQualityByCoordinatesCall
                                                                      .call(
                                                                      pageViewUserCitiesRecord.latlng?.latitude,
                                                                    pageViewUserCitiesRecord.latlng?.longitude,

                                                                  ),
                                                              builder: (context,
                                                                  snapshot) {
                                                                // Customize what your widget looks like when it's loading.
                                                                if (!snapshot
                                                                    .hasData) {
                                                                  return Center(
                                                                    child:
                                                                        SizedBox(
                                                                      width:
                                                                          20.0,
                                                                      height:
                                                                          20.0,
                                                                      child:
                                                                          CircularProgressIndicator(
                                                                        valueColor:
                                                                            AlwaysStoppedAnimation<Color>(
                                                                          FlutterFlowTheme.of(context)
                                                                              .indigoDye,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }
                                                                final textAirQualityCurrentConditionResponse =
                                                                    snapshot
                                                                        .data!;
                                                                return GradientText(
                                                                  valueOrDefault<
                                                                      String>(
                                                                    AirQualityByCoordinatesCall
                                                                        .aqiint(
                                                                      textAirQualityCurrentConditionResponse
                                                                          .jsonBody,
                                                                    )?.toString(),
                                                                    '0',
                                                                  ),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .start,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .override(
                                                                        fontFamily:
                                                                            'Manrope',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .secondary,
                                                                        fontSize:
                                                                            40.0,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                      ),
                                                                  colors: [
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText
                                                                  ],
                                                                  gradientDirection:
                                                                      GradientDirection
                                                                          .ltr,
                                                                  gradientType:
                                                                      GradientType
                                                                          .linear,
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                          Align(
                                                            alignment:
                                                                const AlignmentDirectional(
                                                                    1.0, 0.0),
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          16.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                              child: InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  await pageViewUserCitiesRecord
                                                                      .reference
                                                                      .delete();
                                                                },
                                                                child: Icon(
                                                                  Icons.cancel,
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  size: 24.0,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            back: Padding(
                                              padding: const EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              child: Container(
                                                width: double.infinity,
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.1,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      blurRadius: 3.0,
                                                      color: Color(0x33000000),
                                                      offset: Offset(0.0, 1.0),
                                                    )
                                                  ],
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceAround,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceEvenly,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Text(
                                                              'PM2.5: ',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium,
                                                            ),
                                                            FutureBuilder<
                                                                ApiCallResponse>(
                                                              future:
                                                                  AirQualityByCoordinatesCall
                                                                      .call(
                                                                      pageViewUserCitiesRecord.latlng?.latitude,
                                                                    pageViewUserCitiesRecord.latlng?.longitude,

                                                                  ),
                                                              builder: (context,
                                                                  snapshot) {
                                                                // Customize what your widget looks like when it's loading.
                                                                if (!snapshot
                                                                    .hasData) {
                                                                  return Center(
                                                                    child:
                                                                        SizedBox(
                                                                      width:
                                                                          20.0,
                                                                      height:
                                                                          20.0,
                                                                      child:
                                                                          CircularProgressIndicator(
                                                                        valueColor:
                                                                            AlwaysStoppedAnimation<Color>(
                                                                          FlutterFlowTheme.of(context)
                                                                              .indigoDye,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }
                                                                final textAirQualityCurrentConditionResponse =
                                                                    snapshot
                                                                        .data!;
                                                                return Text(
                                                                  valueOrDefault<
                                                                      String>(
                                                                    AirQualityByCoordinatesCall
                                                                        .concentrationPM25(
                                                                      textAirQualityCurrentConditionResponse
                                                                          .jsonBody,
                                                                    )?.toString(),
                                                                    '0',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium,
                                                                );
                                                              },
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Text(
                                                              'PM10: ',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium,
                                                            ),
                                                            FutureBuilder<
                                                                ApiCallResponse>(
                                                              future:
                                                                  AirQualityByCoordinatesCall
                                                                      .call(
                                                                      pageViewUserCitiesRecord.latlng?.latitude,
                                                                    pageViewUserCitiesRecord.latlng?.longitude,

                                                                  ),
                                                              builder: (context,
                                                                  snapshot) {
                                                                // Customize what your widget looks like when it's loading.
                                                                if (!snapshot
                                                                    .hasData) {
                                                                  return Center(
                                                                    child:
                                                                        SizedBox(
                                                                      width:
                                                                          20.0,
                                                                      height:
                                                                          20.0,
                                                                      child:
                                                                          CircularProgressIndicator(
                                                                        valueColor:
                                                                            AlwaysStoppedAnimation<Color>(
                                                                          FlutterFlowTheme.of(context)
                                                                              .indigoDye,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }
                                                                final textAirQualityCurrentConditionResponse =
                                                                    snapshot
                                                                        .data!;
                                                                return Text(
                                                                  valueOrDefault<
                                                                      String>(
                                                                    AirQualityByCoordinatesCall
                                                                        .concentrationPM10(
                                                                      textAirQualityCurrentConditionResponse
                                                                          .jsonBody,
                                                                    )?.toString(),
                                                                    '0',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium,
                                                                );
                                                              },
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceEvenly,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Text(
                                                              'CO: ',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium,
                                                            ),
                                                            FutureBuilder<
                                                                ApiCallResponse>(
                                                              future:
                                                                  AirQualityByCoordinatesCall
                                                                      .call(
                                                                      pageViewUserCitiesRecord.latlng?.latitude,
                                                                    pageViewUserCitiesRecord.latlng?.longitude,

                                                                  ),
                                                              builder: (context,
                                                                  snapshot) {
                                                                // Customize what your widget looks like when it's loading.
                                                                if (!snapshot
                                                                    .hasData) {
                                                                  return Center(
                                                                    child:
                                                                        SizedBox(
                                                                      width:
                                                                          20.0,
                                                                      height:
                                                                          20.0,
                                                                      child:
                                                                          CircularProgressIndicator(
                                                                        valueColor:
                                                                            AlwaysStoppedAnimation<Color>(
                                                                          FlutterFlowTheme.of(context)
                                                                              .indigoDye,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }
                                                                final textAirQualityCurrentConditionResponse =
                                                                    snapshot
                                                                        .data!;
                                                                return Text(
                                                                  valueOrDefault<
                                                                      String>(
                                                                    AirQualityByCoordinatesCall
                                                                        .concentrationCO(
                                                                      textAirQualityCurrentConditionResponse
                                                                          .jsonBody,
                                                                    )?.toString(),
                                                                    '0',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium,
                                                                );
                                                              },
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Text(
                                                              'O3: ',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium,
                                                            ),
                                                            FutureBuilder<
                                                                ApiCallResponse>(
                                                              future:
                                                                  AirQualityByCoordinatesCall
                                                                      .call(
                                                                      pageViewUserCitiesRecord.latlng?.latitude,
                                                                    pageViewUserCitiesRecord.latlng?.longitude,

                                                                  ),
                                                              builder: (context,
                                                                  snapshot) {
                                                                // Customize what your widget looks like when it's loading.
                                                                if (!snapshot
                                                                    .hasData) {
                                                                  return Center(
                                                                    child:
                                                                        SizedBox(
                                                                      width:
                                                                          20.0,
                                                                      height:
                                                                          20.0,
                                                                      child:
                                                                          CircularProgressIndicator(
                                                                        valueColor:
                                                                            AlwaysStoppedAnimation<Color>(
                                                                          FlutterFlowTheme.of(context)
                                                                              .indigoDye,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }
                                                                final textAirQualityCurrentConditionResponse =
                                                                    snapshot
                                                                        .data!;
                                                                return Text(
                                                                  valueOrDefault<
                                                                      String>(
                                                                    AirQualityByCoordinatesCall
                                                                        .concentrationO3(
                                                                      textAirQualityCurrentConditionResponse
                                                                          .jsonBody,
                                                                    )?.toString(),
                                                                    '0',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium,
                                                                );
                                                              },
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceEvenly,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Text(
                                                              'SO2: ',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium,
                                                            ),
                                                            FutureBuilder<
                                                                ApiCallResponse>(
                                                              future:
                                                                  AirQualityByCoordinatesCall
                                                                      .call(
                                                                      pageViewUserCitiesRecord.latlng?.latitude,
                                                                    pageViewUserCitiesRecord.latlng?.longitude,

                                                                  ),
                                                              builder: (context,
                                                                  snapshot) {
                                                                // Customize what your widget looks like when it's loading.
                                                                if (!snapshot
                                                                    .hasData) {
                                                                  return Center(
                                                                    child:
                                                                        SizedBox(
                                                                      width:
                                                                          20.0,
                                                                      height:
                                                                          20.0,
                                                                      child:
                                                                          CircularProgressIndicator(
                                                                        valueColor:
                                                                            AlwaysStoppedAnimation<Color>(
                                                                          FlutterFlowTheme.of(context)
                                                                              .indigoDye,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }
                                                                final textAirQualityCurrentConditionResponse =
                                                                    snapshot
                                                                        .data!;
                                                                return Text(
                                                                  valueOrDefault<
                                                                      String>(
                                                                    AirQualityByCoordinatesCall
                                                                        .concentrationSO2(
                                                                      textAirQualityCurrentConditionResponse
                                                                          .jsonBody,
                                                                    )?.toString(),
                                                                    '0',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium,
                                                                );
                                                              },
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Text(
                                                              'NO2: ',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium,
                                                            ),
                                                            FutureBuilder<
                                                                ApiCallResponse>(
                                                              future:
                                                                  AirQualityByCoordinatesCall
                                                                      .call(
                                                                      pageViewUserCitiesRecord.latlng?.latitude,
                                                                    pageViewUserCitiesRecord.latlng?.longitude,

                                                                  ),
                                                              builder: (context,
                                                                  snapshot) {
                                                                // Customize what your widget looks like when it's loading.
                                                                if (!snapshot
                                                                    .hasData) {
                                                                  return Center(
                                                                    child:
                                                                        SizedBox(
                                                                      width:
                                                                          20.0,
                                                                      height:
                                                                          20.0,
                                                                      child:
                                                                          CircularProgressIndicator(
                                                                        valueColor:
                                                                            AlwaysStoppedAnimation<Color>(
                                                                          FlutterFlowTheme.of(context)
                                                                              .indigoDye,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }
                                                                final textAirQualityCurrentConditionResponse =
                                                                    snapshot
                                                                        .data!;
                                                                return Text(
                                                                  valueOrDefault<
                                                                      String>(
                                                                    AirQualityByCoordinatesCall
                                                                        .concentrationNO2(
                                                                      textAirQualityCurrentConditionResponse
                                                                          .jsonBody,
                                                                    )?.toString(),
                                                                    '0',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium,
                                                                );
                                                              },
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    Align(
                                      alignment:
                                          const AlignmentDirectional(-1.0, 1.0),
                                      child: Padding(
                                        padding: const EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 0.0, 16.0),
                                        child: smooth_page_indicator
                                            .SmoothPageIndicator(
                                          controller: _model
                                                  .pageViewController ??=
                                              PageController(
                                                  initialPage: min(
                                                      0,
                                                      pageViewUserCitiesRecordList
                                                              .length -
                                                          1)),
                                          count: pageViewUserCitiesRecordList
                                              .length,
                                          axisDirection: Axis.horizontal,
                                          onDotClicked: (i) async {
                                            await _model.pageViewController!
                                                .animateToPage(
                                              i,
                                              duration:
                                                  const Duration(milliseconds: 500),
                                              curve: Curves.ease,
                                            );
                                          },
                                          effect: smooth_page_indicator
                                              .ExpandingDotsEffect(
                                            expansionFactor: 3.0,
                                            spacing: 8.0,
                                            radius: 16.0,
                                            dotWidth: 16.0,
                                            dotHeight: 8.0,
                                            dotColor:
                                                FlutterFlowTheme.of(context)
                                                    .accent3,
                                            activeDotColor:
                                                FlutterFlowTheme.of(context)
                                                    .indigoDye,
                                            paintStyle: PaintingStyle.fill,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        Align(
                          alignment: const AlignmentDirectional(0.0, 0.0),
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                16.0, 16.0, 0.0, 8.0),
                            child: Text(
                              'Add new favourite location',
                              textAlign: TextAlign.start,
                              style: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .override(
                                    fontFamily: 'Manrope',
                                    fontSize: 16.0,
                                  ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: FlutterFlowPlacePicker(
                            key: const ValueKey("placepickerHomePage"),
                            iOSGoogleMapsApiKey:
                                'your_api_key',
                            androidGoogleMapsApiKey:
                                'your_api_key',
                            webGoogleMapsApiKey:
                                'your_api_key',
                            onSelect: (place) async {
                              setState(() => _model.placePickerValue = place);
                            },
                            defaultText: 'Search Location',
                            icon: Icon(
                              Icons.place,
                              color: FlutterFlowTheme.of(context).info,
                              size: 16.0,
                            ),
                            buttonOptions: FFButtonOptions(
                              width: double.infinity,
                              height: 40.0,
                              color: FlutterFlowTheme.of(context).button,
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    fontFamily: 'Manrope',
                                    color: FlutterFlowTheme.of(context).info,
                                  ),
                              elevation: 2.0,
                              borderSide: const BorderSide(
                                color: Colors.transparent,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(24.0),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              16.0, 16.0, 16.0, 16.0),
                          child: FFButtonWidget(
                            key: const ValueKey("buttonAddCity"),
                            onPressed: () async {
                              if (_model.placePickerValue.city != '') {
                                await UserCitiesRecord.collection
                                    .doc()
                                    .set(createUserCitiesRecordData(
                                      uid: currentUserReference,
                                      savedCity: valueOrDefault<String>(
                                        _model.placePickerValue.city,
                                        'Milan',
                                      ),
                                  latlng: _model.placePickerValue.latLng
                                    ));
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Select a location first!',
                                      style: TextStyle(
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                      ),
                                    ),
                                    duration: const Duration(milliseconds: 2000),
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).tertiary,
                                  ),
                                );
                              }
                            },
                            text: 'Add new city',
                            options: FFButtonOptions(
                              width: double.infinity,
                              height: 40.0,
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  24.0, 0.0, 24.0, 0.0),
                              iconPadding: const EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: FlutterFlowTheme.of(context).button,
                              textStyle:
                                  FlutterFlowTheme.of(context).titleSmall,
                              elevation: 3.0,
                              borderSide: const BorderSide(
                                color: Colors.transparent,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(24.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
