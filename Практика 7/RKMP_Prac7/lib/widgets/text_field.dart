import 'package:flutter/material.dart';

// типы полей кастомной формы
enum InputFieldType { name, email, password, confirmPassword }

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.inputType,
    required this.labelText,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.matchController,
    this.textInputAction = TextInputAction.next,
    this.onFieldSubmitted,
  });

  final InputFieldType inputType;
  final String labelText;
  final String hintText;
  final Widget prefixIcon;
  final TextEditingController controller;
  final TextEditingController? matchController;
  final TextInputAction textInputAction;
  final void Function(String)? onFieldSubmitted;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool hidePassword = true;

  bool get isSecret =>
      widget.inputType == InputFieldType.password ||
      widget.inputType == InputFieldType.confirmPassword;

  // проверка значения поля
  String? validator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Поле не может быть пустым';
    }

    switch (widget.inputType) {
      case InputFieldType.name:
        final reg = RegExp(r'^[A-Za-zА-Яа-яЁё\s]+$');
        if (!reg.hasMatch(value.trim())) {
          return 'ФИО: только буквы и пробелы';
        }
        return null;
      case InputFieldType.email:
        final reg = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
        if (!reg.hasMatch(value.trim())) {
          return 'Некорректный email';
        }
        return null;
      case InputFieldType.password:
        final reg = RegExp(r'^(?=.*[A-Za-zА-Яа-яЁё])(?=.*\d)(?=.*[+\-_]).{6,}$');
        if (!reg.hasMatch(value)) {
          return 'Пароль: от 6 символов, буквы, цифры и + _ -';
        }
        return null;
      case InputFieldType.confirmPassword:
        if (widget.matchController != null &&
            value != widget.matchController!.text) {
          return 'Пароли не совпадают';
        }
        final reg = RegExp(r'^(?=.*[A-Za-zА-Яа-яЁё])(?=.*\d)(?=.*[+\-_]).{6,}$');
        if (!reg.hasMatch(value)) {
          return 'Пароль: от 6 символов, буквы, цифры и + _ -';
        }
        return null;
    }
  }

  OutlineInputBorder _border(Color color, {double width = 1.5}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: isSecret && hidePassword,
      keyboardType: widget.inputType == InputFieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
      textInputAction: widget.textInputAction,
      onFieldSubmitted: widget.onFieldSubmitted ??
          (_) => FocusScope.of(context).nextFocus(),
      validator: validator,
      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        prefixIcon: widget.prefixIcon,
        suffixIcon: isSecret
            ? IconButton(
                icon: Icon(
                  hidePassword ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () {
                  setState(() => hidePassword = !hidePassword);
                },
              )
            : null,
        border: _border(Colors.black87),
        enabledBorder: _border(Colors.black87),
        focusedBorder: _border(const Color(0xFFB71C1C), width: 2),
        errorBorder: _border(Colors.red, width: 2),
        focusedErrorBorder: _border(Colors.red, width: 2),
      ),
    );
  }
}
