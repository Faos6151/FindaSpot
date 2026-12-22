import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'n_p_s_feedback_model.dart';
export 'n_p_s_feedback_model.dart';

class NPSFeedbackWidget extends StatefulWidget {
  const NPSFeedbackWidget({super.key});

  @override
  State<NPSFeedbackWidget> createState() => _NPSFeedbackWidgetState();
}

class _NPSFeedbackWidgetState extends State<NPSFeedbackWidget> {
  late NPSFeedbackModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NPSFeedbackModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.0,
      height: 300.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        border: Border.all(
          color: FlutterFlowTheme.of(context).secondary,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: (FFMainAxisAlignment.spaceEvenly).flutterValue,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
            child: Text(
              'Would you recommend \nFindaSpot to a friend?',
              style: FlutterFlowTheme.of(context).titleLarge.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).titleLarge.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleLarge.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).secondary,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
            ),
          ),
          InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: RatingBar.builder(
              onRatingUpdate: (newValue) async {
                safeSetState(() => _model.ratingBarValue = newValue);
                logFirebaseEvent('N_P_S_FEEDBACK_RatingBar_rzdkt02w_ON_TAP');
                logFirebaseEvent('RatingBar_backend_call');

                await currentUserReference!.update(createUsersRecordData(
                  nps: _model.ratingBarValue?.round(),
                ));
              },
              itemBuilder: (context, index) => Icon(
                Icons.star,
                color: FlutterFlowTheme.of(context).primary,
              ),
              direction: Axis.horizontal,
              initialRating: _model.ratingBarValue ??= 1.0,
              unratedColor: FlutterFlowTheme.of(context).accent1,
              itemCount: 10,
              itemSize: 29.0,
              glowColor: FlutterFlowTheme.of(context).primary,
            ),
          ),
          FFButtonWidget(
            onPressed: () async {
              logFirebaseEvent('N_P_S_FEEDBACK_COMP_Submit_ON_TAP');
              logFirebaseEvent('Submit_backend_call');

              await currentUserReference!.update(createUsersRecordData(
                nps: _model.ratingBarValue?.round(),
              ));
              logFirebaseEvent('Submit_dismiss_dialog');
              Navigator.pop(context);
            },
            text: 'Submit',
            options: FFButtonOptions(
              height: 40.0,
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
              color: FlutterFlowTheme.of(context).primary,
              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).titleSmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleSmall.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).primaryBackground,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).titleSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleSmall.fontStyle,
                  ),
              elevation: 0.0,
              borderSide: BorderSide(
                color: FlutterFlowTheme.of(context).primaryBackground,
                width: 2.0,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ],
      ),
    );
  }
}
