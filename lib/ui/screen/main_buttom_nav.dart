import 'package:flutter/material.dart';
import 'package:task_maneger_project/ui/screen/cancel_task_screen.dart';
import 'package:task_maneger_project/ui/screen/completed_task_screen.dart';
import 'package:task_maneger_project/ui/screen/new_task_screen.dart';
import 'package:task_maneger_project/ui/screen/progress_task_screen.dart';

import '../widget/tm_app_bar.dart';

class MainButtomNav extends StatefulWidget {
  const MainButtomNav({super.key});

  @override
  State<MainButtomNav> createState() => _MainButtomNavState();
}

class _MainButtomNavState extends State<MainButtomNav> {
  int _selectedIndex = 0;

  List<Widget> _screen = const [
    NewTaskScreen(),
    ProgressTaskScreen(),
    CompletedTaskScreen(),
    CancelTaskScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(
        onUpdateAppbar: () {
          setState(() {});
        },
      ),
      body: _screen[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },

        destinations: [
          NavigationDestination(
            icon: Icon(Icons.new_label_outlined, color: Colors.blue),
            label: 'New Task',
          ),
          NavigationDestination(
            icon: Icon(Icons.running_with_errors, color: Colors.purple),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.task_outlined, color: Colors.green),
            label: 'Completed',
          ),
          NavigationDestination(
            icon: Icon(Icons.cancel_outlined, color: Colors.red),
            label: 'Canceled',
          ),
        ],
      ),
    );
  }
}
