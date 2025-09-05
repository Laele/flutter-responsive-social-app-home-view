import 'package:flutter/material.dart';
import 'package:flutter_responsive_social_app/const.dart';

class ContainerTextPlaceholder extends StatelessWidget {
  const ContainerTextPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 10,
      decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(Const.borderRadiusContainer)),
    );
  }
}
