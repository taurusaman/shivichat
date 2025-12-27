import 'package:flutter/material.dart';
import '../widgets/top_switcher.dart';
import 'users_page.dart';
import 'history_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _switchIndex = 0;
  final PageController _pageController = PageController();

  void _onSwitch(int index) {
    setState(() {
      _switchIndex = index;
      _pageController.jumpToPage(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TopSwitcher(
          selectedIndex: _switchIndex,
          onChanged: _onSwitch,
          labels: const ['Users', 'Chat History'],
        ),
        Expanded(
          child: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              UsersPage(),
              HistoryPage(),
            ],
          ),
        ),
      ],
    );
  }
}
