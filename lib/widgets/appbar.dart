import 'package:flutter/material.dart';
import 'package:flutter_responsive_social_app/const.dart';
import 'package:flutter_responsive_social_app/responsive.dart';
import 'package:flutter_responsive_social_app/widgets/center_sections_appbar.dart';
import 'package:flutter_responsive_social_app/widgets/widgets.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: kToolbarHeight, child: Responsive.isMobile(context) ? _MyAppBarMobile() : _MyAppBarDesktop());
  }
}

class SideAppBarMobile extends StatefulWidget {
  const SideAppBarMobile({super.key});

  @override
  State<SideAppBarMobile> createState() => _SideAppBarMobileState();
}

class _SideAppBarMobileState extends State<SideAppBarMobile> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: Const.spaceHorizontalRow),
        LogoAppBar(),
        SizedBox(width: Const.spaceHorizontalRow),
        IconButton(icon: (Icon(Icons.search)), onPressed: () {}),
      ],
    );
  }
}

class _MyAppBarMobile extends StatelessWidget {
  const _MyAppBarMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SideAppBarMobile(),
        Expanded(child: SideNotificationsAppbar()),
      ],
    );
  }
}

class _MyAppBarDesktop extends StatefulWidget {
  const _MyAppBarDesktop({super.key});

  @override
  State<_MyAppBarDesktop> createState() => _MyAppBarDesktopState();
}

class _MyAppBarDesktopState extends State<_MyAppBarDesktop> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Row(
            children: [
              SizedBox(width: Const.spaceHorizontalRow),
              LogoAppBar(),
              SizedBox(width: Const.spaceHorizontalRow),
              Expanded(child: SearchTextFieldAppBar()),
            ],
          ),
        ),

        Expanded(flex: 4, child: CenterSectionsAppBar()),
        Expanded(flex: 2, child: SideNotificationsAppbar()),
      ],
    );
  }
}
