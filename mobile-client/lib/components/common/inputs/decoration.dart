import 'package:flutter/material.dart';

class BasicDecoration {
  static InputDecoration getInputDecoration(
    BuildContext ctx,
    String labelText,
    Widget? prefixIcon, {
    bool disabled = false,
  }) {
    return InputDecoration(
      prefixIcon: prefixIcon,
      fillColor: Colors.white,
      filled: true,
      enabled: !disabled,
      disabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.black12,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.black12,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Theme.of(ctx).primaryColor,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: Colors.red,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.red,
        ),
      ),
      contentPadding: const EdgeInsets.only(
        left: 10,
        right: 10,
      ),
      labelText: labelText,
      labelStyle: const TextStyle(
        fontSize: 12,
        color: Colors.grey,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
