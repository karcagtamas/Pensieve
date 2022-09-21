import 'package:flutter/material.dart';
import 'package:pensieve/components/common/inputs/decoration.dart';

class BasicInput extends StatefulWidget {
  final TextEditingController textEditingController;
  final String labelText;

  final Icon? prefixIcon;
  final bool isPassword;
  final String? Function(String?)? validator;
  final bool isRequired;
  final bool isEmail;
  final int lines;
  final void Function()? onTap;
  final bool readOnly;
  final bool disabled;
  final void Function(String? value)? onChanged;

  const BasicInput({
    Key? key,
    required this.textEditingController,
    required this.labelText,
    this.prefixIcon,
    this.isPassword = false,
    this.validator,
    this.isRequired = false,
    this.isEmail = false,
    this.lines = 1,
    this.onTap,
    this.readOnly = false,
    this.disabled = false,
    this.onChanged,
  }) : super(key: key);

  @override
  State<BasicInput> createState() => _BasicInputState();
}

class _BasicInputState extends State<BasicInput> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: const TextStyle(
        fontSize: 14,
        color: Colors.black54,
        fontWeight: FontWeight.bold,
      ),
      maxLines: widget.lines,
      keyboardType:
          widget.lines == 1 ? TextInputType.text : TextInputType.multiline,
      controller: widget.textEditingController,
      decoration: BasicDecoration.getInputDecoration(
        context,
        widget.labelText,
        widget.prefixIcon,
        disabled: widget.disabled,
      ),
      readOnly: widget.readOnly,
      onTap: widget.onTap,
      obscureText: widget.isPassword,
      onChanged: widget.onChanged,
      validator: (val) {
        if (widget.isRequired && (val == null || val.isEmpty)) {
          return "${widget.labelText} is required";
        }

        if (val != null) {
          if (widget.isEmail &&
              !RegExp("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+.[a-z]").hasMatch(val)) {
            return "${widget.labelText} is not a valid e-mail address";
          }
        }

        if (widget.validator != null) {
          return widget.validator!(val);
        }

        return null;
      },
    );
  }
}
