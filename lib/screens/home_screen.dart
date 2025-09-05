// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:flutter_responsive_social_app/responsive.dart';
import 'package:flutter_responsive_social_app/widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final TrackingScrollController _homeFeedScrollController = TrackingScrollController();
  final TrackingScrollController _friendsScrollController = TrackingScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(preferredSize: Size.fromHeight(kToolbarHeight), child: MyAppBar()),
      body: Center(
        child: Responsive(
          mobile: HomeViewMobile(homeFeedScrollController: _homeFeedScrollController),
          tablet: HomeViewTablet(friendsScrollController: _friendsScrollController, homeFeedScrollController: _homeFeedScrollController),
          desktop: HomeViewDesktop(friendsScrollController: _friendsScrollController, homeFeedScrollController: _homeFeedScrollController),
        ),
      ),
      drawer: Drawer(),
      bottomNavigationBar: Responsive.isMobile(context)
          ? BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              items: [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
                BottomNavigationBarItem(icon: Icon(Icons.tv), label: 'marketplace'),
                BottomNavigationBarItem(icon: Icon(Icons.group), label: 'friends'),
                BottomNavigationBarItem(icon: Icon(Icons.gamepad), label: 'games'),
              ],
            )
          : null,
    );
  }
}

class HomeViewMobile extends StatelessWidget {
  final TrackingScrollController homeFeedScrollController;
  const HomeViewMobile({Key? key, required this.homeFeedScrollController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: Container(child: HomeFeedList(scrollController: homeFeedScrollController)),
        ),
      ],
    );
  }
}

class HomeViewTablet extends StatelessWidget {
  final TrackingScrollController friendsScrollController;
  final TrackingScrollController homeFeedScrollController;
  const HomeViewTablet({super.key, required this.friendsScrollController, required this.homeFeedScrollController});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 4, child: HomeFeedList(scrollController: homeFeedScrollController)),
        Expanded(flex: 1, child: SideSectionsHomeList()),
      ],
    );
    ;
  }
}

class HomeViewDesktop extends StatelessWidget {
  final TrackingScrollController friendsScrollController;
  final TrackingScrollController homeFeedScrollController;
  const HomeViewDesktop({super.key, required this.friendsScrollController, required this.homeFeedScrollController});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 1, child: SideSectionsHomeList()),
        Expanded(flex: 4, child: HomeFeedList(scrollController: homeFeedScrollController)),
        Expanded(flex: 1, child: SideSectionsHomeList()),
      ],
    );
  }
}
