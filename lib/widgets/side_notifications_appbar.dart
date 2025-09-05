import 'package:flutter/material.dart';
import 'package:flutter_responsive_social_app/const.dart';

class SideNotificationsAppbar extends StatelessWidget {
  const SideNotificationsAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Spacer(),
        IconButton(onPressed: () {}, icon: Icon(Icons.grid_view_rounded)),
        SizedBox(width: Const.spaceHorizontalRow),
        IconButton(onPressed: () {}, icon: Icon(Icons.message)),
        SizedBox(width: Const.spaceHorizontalRow),
        IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
        SizedBox(width: Const.spaceHorizontalRow),
        GestureDetector(
          onTap: () {},
          child: CircleAvatar(backgroundImage: AssetImage('lib/assets/images/user-image.png')),
        ),
        SizedBox(width: Const.spaceHorizontalRow),
      ],
    );
  }
}
