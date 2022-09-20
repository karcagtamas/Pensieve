import 'package:flutter/material.dart';
import 'package:pensieve/enums/timeline_category.enum.dart';

class AddTimelineScreen extends StatelessWidget {
  const AddTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(bottom: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildButton(
                'For myself',
                TimelineCategory.private,
                context,
                disabled: true,
              ),
              _buildButton(
                'For group',
                TimelineCategory.group,
                context,
                disabled: true,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildButton(
                'For my child',
                TimelineCategory.child,
                context,
                disabled: true,
              ),
              _buildButton(
                'For my parent',
                TimelineCategory.parent,
                context,
                disabled: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildButton(
    String title,
    TimelineCategory category,
    BuildContext ctx, {
    bool disabled = false,
  }) {
    return GestureDetector(
      onTap: () {
        if (disabled) {
          return;
        }

        // TODO: Open creator with the given category
      },
      child: Container(
        width: 160,
        height: 120,
        margin: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: disabled ? Colors.black : Theme.of(ctx).primaryColor,
            width: 2,
          ),
          color: disabled ? Colors.grey : Theme.of(ctx).primaryColorLight,
        ),
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: disabled ? Colors.black : Theme.of(ctx).primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
