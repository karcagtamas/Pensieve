import 'package:flutter/material.dart';
import 'package:pensieve/components/common/inputs/basic_input.dart';

class BasicDatePicker extends StatefulWidget {
  final TextEditingController dateController;
  final String labelText;
  final bool isRequired;

  const BasicDatePicker({
    Key? key,
    required this.dateController,
    required this.labelText,
    this.isRequired = false,
  }) : super(key: key);

  @override
  State<BasicDatePicker> createState() => _BasicDatePickerState();
}

class _BasicDatePickerState extends State<BasicDatePicker> {
  @override
  Widget build(BuildContext context) {
    return BasicInput(
      textEditingController: widget.dateController,
      labelText: 'Birthday',
      readOnly: true,
      isRequired: widget.isRequired,
      onTap: () async {
        var date = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime(DateTime.now().year + 1),
        );

        if (date == null) {
          if (!widget.isRequired) {
            widget.dateController.text = "";
          }
        } else {
          widget.dateController.text = date.toString().substring(0, 10);
        }
      },
    );
  }
}
