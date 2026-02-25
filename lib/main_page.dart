import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled24/main_provider.dart';
import 'package:provider/provider.dart';

import '../history.dart';
import '../home_page.dart';
import '../profile_page.dart';

class MainPage extends StatelessWidget {
  static const id = "/main_page";

  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MainProvider(),
      builder: (context, widget) {
        final mainProvider = Provider.of<MainProvider>(context, listen: false);
        return Scaffold(
          body: PageView(
            onPageChanged: mainProvider.onPageChanged,
            controller: mainProvider.pageController,
            children: const [HomePage(), HistoryPage(), ProfilePage()],
          ),
          bottomNavigationBar: Consumer<MainProvider>(
            builder: (_, main, _) {
              return BottomNavigationBar(
                currentIndex: main.currentPage,
                onTap: main.onTapNavigatorIcon,
                items: [
                  BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
                  BottomNavigationBarItem(icon: Icon(Icons.format_list_bulleted),label: "History"),
                  BottomNavigationBarItem(icon: Icon(CupertinoIcons.profile_circled),label: "Profile"),
                ],
              );
            },
          ),
        );
      },
    );
  }
}