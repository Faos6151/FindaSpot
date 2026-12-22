import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/occupancy_display_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'labels_statistics_where_page_model.dart';
export 'labels_statistics_where_page_model.dart';

/// I want a page labels Statistics where below is shown all the current
/// percent full each lot is and I want each component to be different for
/// each lot
class LabelsStatisticsWherePageWidget extends StatefulWidget {
  const LabelsStatisticsWherePageWidget({super.key});

  static String routeName = 'LabelsStatisticsWherePage';
  static String routePath = '/labelsStatisticsWherePage';

  @override
  State<LabelsStatisticsWherePageWidget> createState() =>
      _LabelsStatisticsWherePageWidgetState();
}

class _LabelsStatisticsWherePageWidgetState
    extends State<LabelsStatisticsWherePageWidget> {
  late LabelsStatisticsWherePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LabelsStatisticsWherePageModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'LabelsStatisticsWherePage'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('LABELS_STATISTICS_WHERE_LabelsStatistics');
      logFirebaseEvent('LabelsStatisticsWherePage_firestore_quer');
      _model.lotDocsList = await queryLotLocationsRecordOnce();
      logFirebaseEvent('LabelsStatisticsWherePage_update_page_st');
      _model.plainsLotRef = _model.lotDocsList
          ?.where((e) => e.name == 'Plains Lot')
          .toList()
          .firstOrNull
          ?.reference;
      _model.southPlainsLotRef = _model.lotDocsList
          ?.where((e) => e.name == 'South Plains Lot')
          .toList()
          .firstOrNull
          ?.reference;
      _model.brooksideLotRef = _model.lotDocsList
          ?.where((e) => e.name == 'Brookside Lot')
          .toList()
          .elementAtOrNull(0)
          ?.reference;
      _model.ryanparkingRef = _model.lotDocsList
          ?.where((e) => e.name == 'Ryan Center Parking')
          .toList()
          .firstOrNull
          ?.reference;
      _model.greenHallLotRef = _model.lotDocsList
          ?.where((e) => e.name == 'Green Hall Lot')
          .toList()
          .firstOrNull
          ?.reference;
      _model.fineArtsRef = _model.lotDocsList
          ?.where((e) => e.name == 'Fine Arts Lot')
          .toList()
          .firstOrNull
          ?.reference;
      _model.churchLot = _model.lotDocsList
          ?.where((e) => e.name == 'Church Lot')
          .toList()
          .firstOrNull
          ?.reference;
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                shape: BoxShape.rectangle,
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Container(
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'Lot Statistics',
                                  style: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                        lineHeight: 1.4,
                                      ),
                                ),
                                Text(
                                  'Real-time occupancy across all locations',
                                  style: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmall
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ].divide(SizedBox(height: 4.0)),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  'Show Favorites',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                Theme(
                                  data: ThemeData(
                                    checkboxTheme: CheckboxThemeData(
                                      visualDensity: VisualDensity.compact,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                      ),
                                    ),
                                    unselectedWidgetColor:
                                        FlutterFlowTheme.of(context).alternate,
                                  ),
                                  child: Checkbox(
                                    value: _model.checkboxValue ??=
                                        _model.showOnlyLiked,
                                    onChanged: (newValue) async {
                                      safeSetState(() =>
                                          _model.checkboxValue = newValue!);
                                      if (newValue!) {
                                        logFirebaseEvent(
                                            'LABELS_STATISTICS_WHERE_Checkbox_h8yuju2');
                                        logFirebaseEvent(
                                            'Checkbox_update_page_state');
                                        _model.showOnlyLiked = true;
                                        _model.plainsLotRef = _model.lotDocsList
                                            ?.where((e) =>
                                                e.name == 'South Plains Lot')
                                            .toList()
                                            .firstOrNull
                                            ?.reference;
                                        safeSetState(() {});
                                      } else {
                                        logFirebaseEvent(
                                            'LABELS_STATISTICS_WHERE_Checkbox_h8yuju2');
                                        logFirebaseEvent(
                                            'Checkbox_update_page_state');
                                        _model.showOnlyLiked = false;
                                        safeSetState(() {});
                                      }
                                    },
                                    side: (FlutterFlowTheme.of(context)
                                                .alternate !=
                                            null)
                                        ? BorderSide(
                                            width: 2,
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                          )
                                        : null,
                                    activeColor:
                                        FlutterFlowTheme.of(context).primary,
                                    checkColor:
                                        FlutterFlowTheme.of(context).info,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: 1.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).alternate,
                        shape: BoxShape.rectangle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: SingleChildScrollView(
                primary: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Container(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if ((_model.showOnlyLiked == false) ||
                                (currentUserDocument?.favoriteLots.toList() ??
                                        [])
                                    .contains(_model.plainsLotRef))
                              AuthUserStreamWidget(
                                builder: (context) =>
                                    StreamBuilder<List<LotLocationsRecord>>(
                                  stream: queryLotLocationsRecord(
                                    queryBuilder: (lotLocationsRecord) =>
                                        lotLocationsRecord.where(
                                      'name',
                                      isEqualTo: 'Plains Lot',
                                    ),
                                    singleRecord: true,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<LotLocationsRecord>
                                        occupancyDisplayLotLocationsRecordList =
                                        snapshot.data!;
                                    final occupancyDisplayLotLocationsRecord =
                                        occupancyDisplayLotLocationsRecordList
                                                .isNotEmpty
                                            ? occupancyDisplayLotLocationsRecordList
                                                .first
                                            : null;

                                    return wrapWithModel(
                                      model: _model.occupancyDisplayModel1,
                                      updateCallback: () => safeSetState(() {}),
                                      child: OccupancyDisplayWidget(
                                        name: 'Plains Lot',
                                        isLiked: (currentUserDocument
                                                    ?.favoriteLots
                                                    .toList() ??
                                                [])
                                            .contains(
                                                occupancyDisplayLotLocationsRecord
                                                    ?.reference),
                                        itemRef:
                                            occupancyDisplayLotLocationsRecord
                                                ?.reference,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            if ((_model.showOnlyLiked == false) ||
                                (currentUserDocument?.favoriteLots.toList() ??
                                        [])
                                    .contains(_model.southPlainsLotRef))
                              AuthUserStreamWidget(
                                builder: (context) =>
                                    StreamBuilder<List<LotLocationsRecord>>(
                                  stream: queryLotLocationsRecord(
                                    queryBuilder: (lotLocationsRecord) =>
                                        lotLocationsRecord.where(
                                      'name',
                                      isEqualTo: 'South Plains Lot',
                                    ),
                                    singleRecord: true,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<LotLocationsRecord>
                                        occupancyDisplayLotLocationsRecordList =
                                        snapshot.data!;
                                    final occupancyDisplayLotLocationsRecord =
                                        occupancyDisplayLotLocationsRecordList
                                                .isNotEmpty
                                            ? occupancyDisplayLotLocationsRecordList
                                                .first
                                            : null;

                                    return wrapWithModel(
                                      model: _model.occupancyDisplayModel2,
                                      updateCallback: () => safeSetState(() {}),
                                      child: OccupancyDisplayWidget(
                                        name: 'South Plains Lot',
                                        isLiked: (currentUserDocument
                                                    ?.favoriteLots
                                                    .toList() ??
                                                [])
                                            .contains(
                                                occupancyDisplayLotLocationsRecord
                                                    ?.reference),
                                        itemRef:
                                            occupancyDisplayLotLocationsRecord
                                                ?.reference,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            if ((_model.showOnlyLiked == false) ||
                                (currentUserDocument?.favoriteLots.toList() ??
                                        [])
                                    .contains(_model.brooksideLotRef))
                              AuthUserStreamWidget(
                                builder: (context) =>
                                    StreamBuilder<List<LotLocationsRecord>>(
                                  stream: queryLotLocationsRecord(
                                    queryBuilder: (lotLocationsRecord) =>
                                        lotLocationsRecord.where(
                                      'name',
                                      isEqualTo: 'Brookside Lot',
                                    ),
                                    singleRecord: true,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<LotLocationsRecord>
                                        occupancyDisplayLotLocationsRecordList =
                                        snapshot.data!;
                                    final occupancyDisplayLotLocationsRecord =
                                        occupancyDisplayLotLocationsRecordList
                                                .isNotEmpty
                                            ? occupancyDisplayLotLocationsRecordList
                                                .first
                                            : null;

                                    return wrapWithModel(
                                      model: _model.occupancyDisplayModel3,
                                      updateCallback: () => safeSetState(() {}),
                                      child: OccupancyDisplayWidget(
                                        name: 'Brookside Lot',
                                        isLiked: (currentUserDocument
                                                    ?.favoriteLots
                                                    .toList() ??
                                                [])
                                            .contains(
                                                occupancyDisplayLotLocationsRecord
                                                    ?.reference),
                                        itemRef:
                                            occupancyDisplayLotLocationsRecord
                                                ?.reference,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            if ((_model.showOnlyLiked == false) ||
                                (currentUserDocument?.favoriteLots.toList() ??
                                        [])
                                    .contains(_model.ryanparkingRef))
                              AuthUserStreamWidget(
                                builder: (context) =>
                                    StreamBuilder<List<LotLocationsRecord>>(
                                  stream: queryLotLocationsRecord(
                                    queryBuilder: (lotLocationsRecord) =>
                                        lotLocationsRecord.where(
                                      'name',
                                      isEqualTo: 'Ryan Center Parking',
                                    ),
                                    singleRecord: true,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<LotLocationsRecord>
                                        occupancyDisplayLotLocationsRecordList =
                                        snapshot.data!;
                                    final occupancyDisplayLotLocationsRecord =
                                        occupancyDisplayLotLocationsRecordList
                                                .isNotEmpty
                                            ? occupancyDisplayLotLocationsRecordList
                                                .first
                                            : null;

                                    return wrapWithModel(
                                      model: _model.occupancyDisplayModel4,
                                      updateCallback: () => safeSetState(() {}),
                                      child: OccupancyDisplayWidget(
                                        name: 'Ryan Center Parking',
                                        isLiked: (currentUserDocument
                                                    ?.favoriteLots
                                                    .toList() ??
                                                [])
                                            .contains(
                                                occupancyDisplayLotLocationsRecord
                                                    ?.reference),
                                        itemRef:
                                            occupancyDisplayLotLocationsRecord
                                                ?.reference,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            if ((_model.showOnlyLiked == false) ||
                                (currentUserDocument?.favoriteLots.toList() ??
                                        [])
                                    .contains(_model.greenHallLotRef))
                              AuthUserStreamWidget(
                                builder: (context) =>
                                    StreamBuilder<List<LotLocationsRecord>>(
                                  stream: queryLotLocationsRecord(
                                    queryBuilder: (lotLocationsRecord) =>
                                        lotLocationsRecord.where(
                                      'name',
                                      isEqualTo: 'Green Hall Lot',
                                    ),
                                    singleRecord: true,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<LotLocationsRecord>
                                        occupancyDisplayLotLocationsRecordList =
                                        snapshot.data!;
                                    final occupancyDisplayLotLocationsRecord =
                                        occupancyDisplayLotLocationsRecordList
                                                .isNotEmpty
                                            ? occupancyDisplayLotLocationsRecordList
                                                .first
                                            : null;

                                    return wrapWithModel(
                                      model: _model.occupancyDisplayModel5,
                                      updateCallback: () => safeSetState(() {}),
                                      child: OccupancyDisplayWidget(
                                        name: 'Green Hall Lot',
                                        isLiked: (currentUserDocument
                                                    ?.favoriteLots
                                                    .toList() ??
                                                [])
                                            .contains(
                                                occupancyDisplayLotLocationsRecord
                                                    ?.reference),
                                        itemRef:
                                            occupancyDisplayLotLocationsRecord
                                                ?.reference,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            if ((_model.showOnlyLiked == false) ||
                                (currentUserDocument?.favoriteLots.toList() ??
                                        [])
                                    .contains(_model.fineArtsRef))
                              AuthUserStreamWidget(
                                builder: (context) =>
                                    StreamBuilder<List<LotLocationsRecord>>(
                                  stream: queryLotLocationsRecord(
                                    queryBuilder: (lotLocationsRecord) =>
                                        lotLocationsRecord.where(
                                      'name',
                                      isEqualTo: 'Fine Arts Lot',
                                    ),
                                    singleRecord: true,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<LotLocationsRecord>
                                        occupancyDisplayLotLocationsRecordList =
                                        snapshot.data!;
                                    final occupancyDisplayLotLocationsRecord =
                                        occupancyDisplayLotLocationsRecordList
                                                .isNotEmpty
                                            ? occupancyDisplayLotLocationsRecordList
                                                .first
                                            : null;

                                    return wrapWithModel(
                                      model: _model.occupancyDisplayModel6,
                                      updateCallback: () => safeSetState(() {}),
                                      child: OccupancyDisplayWidget(
                                        name: 'Fine Arts Lot',
                                        isLiked: (currentUserDocument
                                                    ?.favoriteLots
                                                    .toList() ??
                                                [])
                                            .contains(
                                                occupancyDisplayLotLocationsRecord
                                                    ?.reference),
                                        itemRef:
                                            occupancyDisplayLotLocationsRecord
                                                ?.reference,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            if ((_model.showOnlyLiked == false) ||
                                (currentUserDocument?.favoriteLots.toList() ??
                                        [])
                                    .contains(_model.churchLot))
                              AuthUserStreamWidget(
                                builder: (context) =>
                                    StreamBuilder<List<LotLocationsRecord>>(
                                  stream: queryLotLocationsRecord(
                                    queryBuilder: (lotLocationsRecord) =>
                                        lotLocationsRecord.where(
                                      'name',
                                      isEqualTo: 'Church Lot',
                                    ),
                                    singleRecord: true,
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<LotLocationsRecord>
                                        occupancyDisplayLotLocationsRecordList =
                                        snapshot.data!;
                                    final occupancyDisplayLotLocationsRecord =
                                        occupancyDisplayLotLocationsRecordList
                                                .isNotEmpty
                                            ? occupancyDisplayLotLocationsRecordList
                                                .first
                                            : null;

                                    return wrapWithModel(
                                      model: _model.occupancyDisplayModel7,
                                      updateCallback: () => safeSetState(() {}),
                                      child: OccupancyDisplayWidget(
                                        name: 'Church Lot',
                                        isLiked: (currentUserDocument
                                                    ?.favoriteLots
                                                    .toList() ??
                                                [])
                                            .contains(
                                                occupancyDisplayLotLocationsRecord
                                                    ?.reference),
                                        itemRef:
                                            occupancyDisplayLotLocationsRecord
                                                ?.reference,
                                      ),
                                    );
                                  },
                                ),
                              ),
                          ].divide(SizedBox(height: 24.0)),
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
    );
  }
}
