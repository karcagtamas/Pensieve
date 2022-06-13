import 'package:flutter/material.dart';

class BasicCheckbox extends StatefulWidget {
  final bool isRequired;
  final String label;
  final void Function(bool?) onChanged;

  const BasicCheckbox({
    Key? key,
    required this.label,
    required this.onChanged,
    this.isRequired = false,
  }) : super(key: key);

  @override
  State<BasicCheckbox> createState() => _BasicCheckboxState();
}

class _BasicCheckboxState extends State<BasicCheckbox> {
  bool? value = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: (v) {
            final val = widget.isRequired && v == null ? false : v;
            setState(() {
              value = val;
            });
            widget.onChanged(val);
          },
        ),
        Text(widget.label),
      ],
    );
  }
}
