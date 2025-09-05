import 'package:flutter/material.dart';
import 'package:flutter_responsive_social_app/const.dart';
import 'package:flutter_responsive_social_app/widgets/container_text_placeholder.dart';

class FriendsColumnList extends StatelessWidget {
  final TrackingScrollController scrollController;
  FriendsColumnList({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Const.paddingContainer),
          child: Row(
            children: [
              Text('Contactos'),
              Spacer(),
              Icon(Icons.search),
              SizedBox(width: Const.spaceHorizontalRow),
              Icon(Icons.more_horiz),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            controller: scrollController,
            itemCount: 20,
            scrollDirection: Axis.vertical,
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
      ],
    );
  }
}
