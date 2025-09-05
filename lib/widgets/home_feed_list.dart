// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_responsive_social_app/const.dart';
import 'package:flutter_responsive_social_app/widgets/container_text_placeholder.dart';

class HomeFeedList extends StatelessWidget {
  final TrackingScrollController scrollController;
  const HomeFeedList({Key? key, required this.scrollController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: scrollController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(Const.paddingContainer),
            child: Container(
              height: MediaQuery.of(context).size.width / 2,
              constraints: BoxConstraints(maxHeight: 300, minHeight: 200),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(Const.borderRadiusContainer), color: Colors.black12),
              child: ScrollConfiguration(
                behavior: MyCustomScrolBehavior(),
                child: ListView.builder(
                  physics: ClampingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: 19,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(left: Const.paddingContainer, top: Const.paddingContainer, bottom: Const.paddingContainer),
                    child: Container(
                      width: MediaQuery.of(context).size.width / 3.5,
                      constraints: BoxConstraints(maxWidth: 150, minWidth: 130),
                      decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(Const.borderRadiusContainer)),
                      child: Padding(
                        padding: const EdgeInsets.all(Const.paddingContainer),
                        child: Column(
                          children: [
                            SizedBox(height: Const.spaceVerticalColumn),
                            Row(
                              children: [
                                CircleAvatar(backgroundColor: Colors.black12),
                                SizedBox(width: Const.spaceHorizontalRow),
                                Expanded(child: Column(children: [ContainerTextPlaceholder()])),
                              ],
                            ),
                            Spacer(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 10,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.all(Const.spaceVerticalColumn),
              child: Container(
                height: MediaQuery.of(context).size.width,
                constraints: BoxConstraints(maxHeight: 800, minHeight: 400),
                decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(Const.borderRadiusContainer)),
                child: Padding(
                  padding: const EdgeInsets.all(Const.paddingContainer),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(backgroundColor: Colors.black12),
                          SizedBox(width: Const.spaceHorizontalRow),
                          Expanded(child: ContainerTextPlaceholder()),
                        ],
                      ),
                      SizedBox(height: Const.spaceVerticalColumn),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(Const.borderRadiusContainer)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyCustomScrolBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {PointerDeviceKind.touch, PointerDeviceKind.mouse};
}
