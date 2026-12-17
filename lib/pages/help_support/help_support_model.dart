import '/flutter_flow/flutter_flow_util.dart';
import 'help_support_widget.dart' show HelpSupportWidget;
import 'package:flutter/material.dart';

class HelpSupportModel extends FlutterFlowModel<HelpSupportWidget> {
  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    unfocusNode.dispose();
  }
}
