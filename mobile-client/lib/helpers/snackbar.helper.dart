import 'package:flutter/material.dart';

class SnackbarHelper {
  static showSuccess(
    BuildContext ctx,
    String message,
  ) {
    _showMessage(
      ctx,
      message,
      Theme.of(ctx).primaryColor,
    );
  }

  static showError(
    BuildContext ctx,
    String message,
  ) {
    _showMessage(
      ctx,
      message,
      Theme.of(ctx).errorColor,
    );
  }

  static _showMessage(
    BuildContext ctx,
    String message,
    Color color,
  ) {
    ScaffoldMessenger.of(ctx).showSnackBar(
      _buildSnackbar(
        message,
        color,
      ),
    );
  }

  static SnackBar _buildSnackbar(
    String message,
    Color color,
  ) {
    return SnackBar(
      content: Text(message),
      backgroundColor: color,
    );
  }
}
