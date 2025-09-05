import 'package:flutter/material.dart';

class LogoAppBar extends StatelessWidget {
  const LogoAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(color: Colors.black26, shape: BoxShape.rectangle, borderRadius: BorderRadius.circular(12)),
    );
  }
}
