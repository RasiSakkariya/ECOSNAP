import 'package:eco_snap/core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

// 1. IMPORT YOUR MAIN SCREENS HERE
import '../citizen/citizen_main_screen.dart'; // Change to your actual path
import '../worker/worker_main_screen.dart';   // Change to your actual path
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    // Show splash for 2 seconds
    await Future.delayed(const Duration(seconds: 2)); 
    if (!mounted) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    
    // Load user data from local storage (SharedPrefs)
    await authProvider.checkAuth();

    // Check if user is logged in
    if (authProvider.isAuthenticated && authProvider.user != null) {
      
      // Get the role and normalize to lowercase to avoid matching errors
      String userRole = authProvider.user!.role.toLowerCase();

      if (userRole == 'citizen') {
        // Direct to Citizen Home
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) =>  CitizenMainScreen()),
        );
      } else if (userRole == 'worker' || userRole == 'employee') {
        // Direct to Worker Home
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) =>  WorkerMainScreen()),
        );
      } else {
        // If role is unknown, send to onboarding
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const OnBoardScreen()),
        );
      }
    } else {
      // User is not logged in, show onboarding
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const OnBoardScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/logo.png',
              scale: 2.5,
              errorBuilder: (context, error, stackTrace) => 
                const Icon(Icons.eco, size: 80, color: AppTColors.primaryGreen),
            ),
            const SizedBox(height: 10),
            Text(
              'EcoSnap',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: AppTColors.primaryGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}