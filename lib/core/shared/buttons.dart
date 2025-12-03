import 'package:flutter/material.dart';
import 'package:note_app/core/constant/colors.dart';

class CustomGenralButton extends StatelessWidget {
  const CustomGenralButton({
    super.key,
    required this.onPressed,
    required this.name,
  });
  final Function() onPressed;
  final String name;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 50,
      color: AppColors.primary,
      textColor: AppColors.secondery,
      minWidth: 200,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      onPressed: onPressed,
      child: Text(name, style: TextStyle(fontSize: 20)),
    );
  }
}
