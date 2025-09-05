import 'package:flutter/material.dart';
import 'package:flutter_responsive_social_app/const.dart';
import 'package:flutter_responsive_social_app/widgets/container_text_placeholder.dart';

class SideSectionsHomeList extends StatelessWidget {
  const SideSectionsHomeList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Const.paddingSection),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(Const.borderRadiusContainer), color: Colors.black12),
        child: Padding(
          padding: const EdgeInsets.all(Const.paddingSection),
          child: ListView.builder(
            itemCount: 30,
            itemBuilder: (context, index) => Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(backgroundColor: Colors.black12),
                    SizedBox(width: Const.spaceHorizontalRow),
                    Expanded(child: ContainerTextPlaceholder()),
                  ],
                ),
                SizedBox(height: Const.spaceVerticalColumn),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
