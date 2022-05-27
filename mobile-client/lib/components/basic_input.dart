import 'package:flutter/material.dart';

class BasicInput extends StatefulWidget {
  final TextEditingController textEditingController;
  final String labelText;

  final Icon? prefixIcon;
  final bool isPassword;
  final String? Function(String?)? validator;
  final bool isRequired;
  final bool isEmail;

  const BasicInput({
    Key? key,
    required this.textEditingController,
    required this.labelText,
    this.prefixIcon,
    this.isPassword = false,
    this.validator,
    this.isRequired = false,
    this.isEmail = false,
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
      keyboardType: TextInputType.text,
      controller: widget.textEditingController,
      decoration: InputDecoration(
        prefixIcon: widget.prefixIcon,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.black12,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor,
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
        labelText: widget.labelText,
        labelStyle: const TextStyle(
          fontSize: 12,
          color: Colors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
      obscureText: widget.isPassword,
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
