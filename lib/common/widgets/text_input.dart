import 'package:flutter/material.dart';

enum InputFieldType { text, number, email, phone, multiline, password }

class CustomTextInput extends StatelessWidget {
  final String label;

  final TextEditingController? controller;
  final String? initialValue;

  final bool readOnly;
  final bool obscureText;

  final InputFieldType inputType;

  final String? errorText;

  final int maxLines;

  final Function(String)? onChanged;

  const CustomTextInput({
    super.key,
    required this.label,
    this.controller,
    this.initialValue,
    this.readOnly = false,
    this.obscureText = false,
    this.inputType = InputFieldType.text,
    this.errorText,
    this.maxLines = 1,
    this.onChanged,
  });

  TextInputType _getKeyboardType() {
    switch (inputType) {
      case InputFieldType.number:
        return TextInputType.number;
      case InputFieldType.email:
        return TextInputType.emailAddress;
      case InputFieldType.phone:
        return TextInputType.phone;
      case InputFieldType.multiline:
        return TextInputType.multiline;
      case InputFieldType.password:
        return TextInputType.visiblePassword;
      default:
        return TextInputType.text;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // LABEL
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade600,
            letterSpacing: 0.5,
          ),
        ),

        const SizedBox(height: 8),

        // INPUT FIELD
        TextFormField(
          controller: controller,
          initialValue: controller == null ? initialValue : null,
          readOnly: readOnly,
          obscureText: obscureText,
          keyboardType: _getKeyboardType(),
          maxLines: inputType == InputFieldType.multiline ? null : maxLines,
          onChanged: onChanged,

          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.blue.shade50.withValues(alpha: 0.4),

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),

            // ERROR UI
            errorText: errorText,

            // NORMAL BORDER
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.blue.shade100),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.blue.shade100),
            ),

            // FOCUSED BORDER
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.blue, width: 1.5),
            ),

            // ERROR BORDER
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
