import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class PasswordField extends StatefulWidget {
  PasswordField({Key? key, this.hintText = 'Password'}) : super(key: key);
  String hintText;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: !isVisible,
      decoration: InputDecoration(
        filled: true,
        fillColor: greyColor,
        border: const OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: blueColor),
          borderRadius: BorderRadius.circular(10),
        ),
        disabledBorder:
            OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            12,
          ),
          borderSide: const BorderSide(
            color: deepOrangeColor,
          ),
        ),
        hintText: widget.hintText,
        hintStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xff8D9196),
        ),
        suffixIcon: IconButton(
          icon: Icon(!isVisible ? Icons.visibility_off : Icons.visibility),
          onPressed: () {
            setState(() {
              isVisible = !isVisible;
            });
          },
        ),
      ),
    );
  }
}
