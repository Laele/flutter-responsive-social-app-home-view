import 'package:flutter/material.dart';

class ContainerSmallCircularPlaceholder extends StatelessWidget {
  const ContainerSmallCircularPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(color: Colors.black12, shape: BoxShape.circle),
    );
  }
}
