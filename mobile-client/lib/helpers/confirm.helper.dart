import 'package:flutter/material.dart';

class ConfirmHelper {
  static Future<bool?> showConfirm(
    BuildContext ctx,
    String text,
  ) {
    return showModalBottomSheet<bool>(
      context: ctx,
      builder: (context) {
        return Wrap(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 12,
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 22,
                  color: Theme.of(context).primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Divider(
              color: Theme.of(context).primaryColor,
            ),
            ListTile(
              title: Text(
                'Confirm',
                style: TextStyle(
                  color: Theme.of(context).errorColor,
                ),
              ),
              onTap: () => Navigator.of(ctx).pop(true),
            ),
            ListTile(
              title: const Text('Cancel'),
              onTap: () => Navigator.of(ctx).pop(false),
            ),
          ],
        );
      },
    );
  }
}
