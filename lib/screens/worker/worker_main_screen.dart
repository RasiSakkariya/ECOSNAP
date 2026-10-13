
import 'package:eco_snap/core/app_theme.dart';
import 'package:eco_snap/screens/worker/complted_task_screen.dart';
import 'package:eco_snap/screens/worker/profile_screen.dart';
import 'package:eco_snap/screens/worker/worker_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';



class WorkerMainScreen extends StatefulWidget {
  @override
  _WorkerMainScreenState createState() => _WorkerMainScreenState();
}

class _WorkerMainScreenState extends State<WorkerMainScreen> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.w600);
  static const List<Widget> _widgetOptions = <Widget>[
     const WorkerHomeScreen(),
   CompletedTaskScreen(),
    const WorkerProfileScreen(),
 
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
     
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withOpacity(.1),
            )
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: GNav(
              textStyle: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
              rippleColor: AppTColors.primaryGreen,
              hoverColor: AppTColors.primaryGreen,
              gap: 8,
              activeColor: Colors.white,
              iconSize: 20,
              
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: Duration(milliseconds: 400),
              tabBackgroundColor: AppTColors.primaryGreen,
              color: AppTColors.primaryGreen,
              tabs: [
                GButton(
                  icon: LineIcons.tasks,
                  text: 'Task',
                ),
                GButton(
                  icon: LineIcons.list,
                  text: 'History',
                ),
             
                GButton(
                  icon: LineIcons.user,
                  text: 'Profile',
                ),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}