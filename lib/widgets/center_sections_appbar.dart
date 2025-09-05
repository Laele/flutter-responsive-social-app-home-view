import 'package:flutter/material.dart';
import 'package:flutter_responsive_social_app/const.dart';

class CenterSectionsAppBar extends StatelessWidget {
  const CenterSectionsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconButton(onPressed: () {}, icon: Icon(Icons.home)),
        SizedBox(width: Const.spaceHorizontalRow),
        IconButton(onPressed: () {}, icon: Icon(Icons.tv)),
        SizedBox(width: Const.spaceHorizontalRow),
        IconButton(onPressed: () {}, icon: Icon(Icons.store)),
        SizedBox(width: Const.spaceHorizontalRow),
        IconButton(onPressed: () {}, icon: Icon(Icons.people_rounded)),
        SizedBox(width: Const.spaceHorizontalRow),
        IconButton(onPressed: () {}, icon: Icon(Icons.gamepad)),
        SizedBox(width: Const.spaceHorizontalRow),
      ],
    );
  }
}
