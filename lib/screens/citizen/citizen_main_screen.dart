// import 'package:flutter/material.dart';
// import 'home_screen.dart';
// import 'request_screen.dart';
// import 'profile_screen.dart';

// class CitizenMainScreen extends StatefulWidget {
//   const CitizenMainScreen({super.key});

//   @override
//   State<CitizenMainScreen> createState() => _CitizenMainScreenState();
// }

// class _CitizenMainScreenState extends State<CitizenMainScreen> {
//   int _currentIndex = 0;

//   final List<Widget> _pages = [
//     const CitizenHomeScreen(),
//     const CitizenRequestScreen(),
//     const CitizenProfileScreen(),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _pages[_currentIndex],
//       bottomNavigationBar: NavigationBar(
//         selectedIndex: _currentIndex,
//         onDestinationSelected: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         destinations: const [
//           NavigationDestination(
//             icon: Icon(Icons.home_outlined),
//             selectedIcon: Icon(Icons.home),
//             label: 'Home',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.add_circle_outline),
//             selectedIcon: Icon(Icons.add_circle),
//             label: 'Request',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.person_outline),
//             selectedIcon: Icon(Icons.person),
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:eco_snap/core/app_theme.dart';
import 'package:eco_snap/screens/citizen/home_screen.dart';
import 'package:eco_snap/screens/citizen/profile_screen.dart';
import 'package:eco_snap/screens/citizen/request_screen.dart';
import 'package:eco_snap/screens/worker/complted_task_screen.dart';
import 'package:eco_snap/screens/worker/profile_screen.dart';
import 'package:eco_snap/screens/worker/worker_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';



class CitizenMainScreen extends StatefulWidget {
  @override
  _CitizenMainScreenState createState() => _CitizenMainScreenState();
}

class _CitizenMainScreenState extends State<CitizenMainScreen> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.w600);
  static const List<Widget> _widgetOptions = <Widget>[
     const CitizenHomeScreen(),
   const CitizenRequestScreen(),
    const CitizenProfileScreen(),
 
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
                  
                  icon: LineIcons.home,
                  text: 'Home',
                ),
                GButton(
                  icon: LineIcons.list,
                  text: 'Requests',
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