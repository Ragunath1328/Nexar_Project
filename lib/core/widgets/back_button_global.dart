import 'package:flutter/material.dart';

class GlobalBackButton extends StatelessWidget {
  final Color color;
  const GlobalBackButton({super.key, this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        side: BorderSide(color: color),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      onPressed: () => Navigator.pop(context),
      icon: Icon(Icons.arrow_back_ios_new, color: color, size: 16),
      label: Text("Back", style: TextStyle(color: color, fontSize: 13)),
    );
  }
}
