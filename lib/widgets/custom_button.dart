import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonText,
    required this.counterIncrease,
  });
  final String buttonText;
  final VoidCallback counterIncrease;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
      onPressed: counterIncrease,
      child: Text(
        buttonText,
        style: TextStyle(color: Colors.black, fontSize: 16),
      ),
    );
  }
}
