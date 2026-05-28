export 'package:chessever2/widgets/hamburger_menu/delete_account_dialog.dart';
import 'package:chessever2/screens/settings/settings_page.dart';
import 'package:flutter/material.dart';

void showSettingsDialog(BuildContext context) {
  // Close hamburger drawer, then push the unified Settings page.
  Navigator.pop(context);
  Navigator.of(context).push(SettingsPage.route());
}
