import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tier_badge_model.dart';
export 'tier_badge_model.dart';

class TierBadgeWidget extends StatefulWidget {
  const TierBadgeWidget({
    super.key,
    Color? tone,
    this.icon,
    String? tier,
  })  : this.tone = tone ?? const Color(0x00000000),
        this.tier = tier ?? 'Elite Spotter';

  final Color tone;
  final Widget? icon;
  final String tier;

  @override
  State<TierBadgeWidget> createState() => _TierBadgeWidgetState();
}

class _TierBadgeWidgetState extends State<TierBadgeWidget> {
  late TierBadgeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TierBadgeModel());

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
      decoration: BoxDecoration(
        color: valueOrDefault<Color>(
          widget.tone,
          FlutterFlowTheme.of(context).tertiary,
        ),
        shape: BoxShape.rectangle,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          valueOrDefault<Widget>(widget.icon, const SizedBox.shrink()),
          Text(
            valueOrDefault<String>(
              widget.tier,
              'Elite Spotter',
            ),
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  font: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelLarge.fontStyle,
                  ),
                  color: valueOrDefault<Color>(
                    widget.tone,
                    FlutterFlowTheme.of(context).tertiary,
                  ),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: FlutterFlowTheme.of(context).labelLarge.fontStyle,
                  lineHeight: 1.4,
                ),
          ),
        ].divide(SizedBox(width: 4.0)),
      ),
    );
  }
}
