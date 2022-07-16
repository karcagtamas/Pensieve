import 'package:flutter/material.dart';
import 'package:pensieve/components/common/inputs/decoration.dart';

class BasicSelect<T, TKey> extends StatefulWidget {
  final String labelText;
  final bool isRequired;
  final List<T> values;
  final TKey Function(T) idGetter;
  final String Function(T) labelGetter;
  final void Function(TKey?) onChanged;
  final TKey? value;

  const BasicSelect({
    Key? key,
    required this.labelText,
    required this.values,
    required this.idGetter,
    required this.labelGetter,
    required this.onChanged,
    this.value,
    this.isRequired = false,
  }) : super(key: key);

  @override
  State<BasicSelect<T, TKey>> createState() => _BasicSelectState<T, TKey>();
}

class _BasicSelectState<T, TKey> extends State<BasicSelect<T, TKey>> {
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<TKey>(
      value: widget.value,
      decoration:
          BasicDecoration.getInputDecoration(context, widget.labelText, null),
      items: widget.values
          .map(
            (e) => DropdownMenuItem<TKey>(
              value: widget.idGetter(e),
              child: Text(widget.labelGetter(e)),
            ),
          )
          .toList(),
      onChanged: widget.onChanged,
      validator: (val) {
        if (widget.isRequired && val == null) {
          return "${widget.labelText} is required";
        }

        return null;
      },
    );
  }
}
