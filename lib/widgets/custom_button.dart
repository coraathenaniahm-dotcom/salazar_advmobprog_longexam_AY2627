import 'package:flutter/material.dart';
import 'custom_font.dart';

class CustomButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback onPressed;
  final String buttonType;

  const CustomButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonType = "filled",
  });

  @override
  Widget build(BuildContext context) {
    final buttonTextColor = Theme.of(context).colorScheme.onSurface;

    if (buttonType == "outlined") {
      return Expanded(
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 10,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: CustomFont(
            text: buttonName,
            fontSize: 12,
            color: buttonTextColor,
          ),
        ),
      );
    }
    return Expanded(
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: 30,
            vertical: 10,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: CustomFont(
          text: buttonName,
          fontSize: 12,
          color: buttonTextColor,
        ),
      ),
    );
  }
}
