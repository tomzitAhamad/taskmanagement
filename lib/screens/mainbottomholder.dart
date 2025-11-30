import 'package:flutter/material.dart';
import 'package:task_management_prac/screens/cancle_task_list_screen.dart';
import 'package:task_management_prac/screens/complete_task_list_screen.dart';
import 'package:task_management_prac/screens/new_task_list_screen.dart';
import 'package:task_management_prac/screens/progress_task_list_screen.dart';
import 'package:task_management_prac/utilities/tm_app_bar.dart';

class Mainbottomholder extends StatefulWidget {
  static String name = 'mainbottomholer';
  const Mainbottomholder({super.key});

  @override
  State<Mainbottomholder> createState() => _MainbottomholderState();
}

class _MainbottomholderState extends State<Mainbottomholder> {
  final List<Widget> screens = [
    NewTaskListScreen(),
    ProgressTaskListScreen(),
    CancelTaskListScreen(),
    CompletedTaskListScreen(),
  ];
  int navIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: tmappbar(),
      body: screens[navIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: navIndex,
        onDestinationSelected: (int index) {
          navIndex = index;
          setState(() {});
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.new_label_outlined),
            label: 'New',
          ),
          NavigationDestination(
            icon: Icon(Icons.access_time),
            label: 'Progress',
          ),
          NavigationDestination(icon: Icon(Icons.cancel), label: 'Cencel'),
          NavigationDestination(icon: Icon(Icons.done), label: 'Completed'),
        ],
      ),
    );
  }
}
