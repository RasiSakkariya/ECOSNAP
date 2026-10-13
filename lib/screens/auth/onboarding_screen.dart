import 'package:eco_snap/core/app_theme.dart';
import 'package:eco_snap/screens/auth/role_selection_screen.dart';
import 'package:flutter/material.dart';


class OnBoardScreen extends StatefulWidget {
  const OnBoardScreen({super.key});

  @override
  State<OnBoardScreen> createState() => _OnBoardScreenState();
}

class _OnBoardScreenState extends State<OnBoardScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
          
            Positioned.fill(
              child: Image.asset(
                'assets/on_board.png',
                fit: BoxFit.cover,
              ),
            ),
         
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black54, 
                      Colors.black87,
                    ],
                    stops: [0.4, 0.7, 1.0], 
                  ),
                ),
              ),
            ),
           
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
           
                  const SizedBox(height: 30),
                
                  const Spacer(), 
                  const Text(
                    'Eco Management',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Access the Eco Snap command center to monitor environmental metrics  manage waste disposal data, and oversee the green initiative ecosystem.',
                           
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 40),
               
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        
                        print('Get Started tapped!');
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>RoleSelectionScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero, 
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        shadowColor: Colors.transparent,
                      ),
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                            AppTColors.darkGreen,AppTColors.primaryGreen
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child:  Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Get Started',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(width: 10),
                               Row(
                                children: [
                                 Icon(
                                  Icons.arrow_forward,
                                  color: Colors.white,
                                  size: 18,)
                                ],
                               )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}