import 'package:agent_app/core/constants/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.height,
    this.width,
    this.hintText,
    required this.isPassword,
    required this.controller,
    this.label,
    this.icon,
    this.isDescription = false,
    this.keyboardType,
  });

  final String? hintText;
  final bool isPassword;
  final String? label;
  final IconData? icon;
  final TextEditingController controller;
  final double? height;
  final double? width;
  final bool isDescription;
  final TextInputType? keyboardType;

  static bool isValidEmail(String value) =>
      RegExp(r'^[\w.+-]+@([\w-]+\.)+[A-Za-z]{2,}$').hasMatch(value.trim());

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;

  bool get _isEmail => widget.keyboardType == TextInputType.emailAddress;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  List<TextInputFormatter>? get _formatters {
    final type = widget.keyboardType;

    if (_isEmail) {
      return [FilteringTextInputFormatter.deny(RegExp(r'\s'))];
    }
    if (type == TextInputType.phone || type == TextInputType.number) {
      return [FilteringTextInputFormatter.digitsOnly];
    }
    if (type == const TextInputType.numberWithOptions(decimal: true)) {
      return [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))];
    }
    return null;
  }

  String? _validate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please Fill ${widget.hintText ?? 'this field'}';
    }
    if (_isEmail && !CustomTextField.isValidEmail(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColors.grayColor),
    );
    final errorBorder = border.copyWith(
      borderSide: const BorderSide(color: Colors.red),
    );

    return SizedBox(
      height: _isEmail
          ? null
          : widget.height ?? (widget.isDescription ? 120 : 60),
      width: widget.width ?? double.infinity,
      child: TextFormField(
        maxLines: widget.isDescription ? 5 : 1,
        controller: widget.controller,
        cursorColor: Colors.black,
        keyboardType: widget.keyboardType,
        inputFormatters: _formatters,
        autocorrect: !_isEmail,
        autovalidateMode:
            _isEmail ? AutovalidateMode.onUserInteraction : null,
        validator: _validate,
        obscureText: _obscureText,
        decoration: InputDecoration(
          prefixIcon: widget.icon != null ? Icon(widget.icon) : null,
          enabledBorder: border,
          focusedBorder: border,
          errorBorder: errorBorder,
          focusedErrorBorder: errorBorder,
          hintText: widget.hintText,
          labelText: widget.label,
          hintStyle: const TextStyle(color: Colors.black),
          fillColor: Colors.white,
          filled: true,
          suffixIcon: widget.isPassword
              ? GestureDetector(
                  onTap: () => setState(() => _obscureText = !_obscureText),
                  child: Icon(
                    _obscureText
                        ? CupertinoIcons.eye_slash
                        : CupertinoIcons.eye,
                    color: AppColors.textColor,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}