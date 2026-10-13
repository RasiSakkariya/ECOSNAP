
import 'dart:convert'; // Import for jsonEncode
import 'package:eco_snap/screens/auth/reset_password%20screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http; // Import http

import '../../providers/auth_provider.dart';
import '../../core/app_theme.dart';
import '../citizen/citizen_main_screen.dart';
import '../worker/worker_main_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final success = await authProvider.login(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      if (success) {
        if (!mounted) return;
        final user = authProvider.user;
        final role = authProvider.selectedRole;
        
        if (user != null) {
            if (user.role == 'employee' || user.role == 'worker') {
                 Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) =>  WorkerMainScreen()),
                    (route) => false,
                 );
            } else {
                 Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) =>  CitizenMainScreen()),
                    (route) => false,
                 );
            }
        } else {
            if (role == UserRole.citizen) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) =>  CitizenMainScreen()),
                (route) => false,
              );
            } else {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => WorkerMainScreen()),
                (route) => false,
              );
            }
        }

      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Login failed. Please check your credentials.',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
            backgroundColor: AppTColors.errorRed,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

 

  

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final isCitizen = authProvider.selectedRole == UserRole.citizen;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background Gradient decoration
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [AppTColors.lightGreen, AppTColors.lightGreen.withOpacity(0.5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Icon / Logo
                        Container(
                          height: 120,
                          width: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppTColors.lightGreen,
                            boxShadow: [
                              BoxShadow(
                                color: AppTColors.primaryGreen.withOpacity(0.2),
                                blurRadius: 20,
                                spreadRadius: 5,
                              )
                            ]
                          ),
                          child: Icon(
                            isCitizen ? Icons.person_rounded : Icons.engineering_rounded,
                            size: 60,
                            color: AppTColors.primaryGreen,
                          ),
                        ),
                        const SizedBox(height: 40),
                        
                        // Header
                        Text(
                          isCitizen ? 'Citizen Login' : 'Worker Login',
                          textAlign: TextAlign.center,
                          style: AppTColors.heading1,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Welcome back! Please sign in.',
                          textAlign: TextAlign.center,
                          style: AppTColors.subtext,
                        ),
                        const SizedBox(height: 40),

                        // Inputs
                        TextFormField(
                          controller: _emailController,
                          decoration: AppTColors.inputDecoration('Email Address', Icons.email_outlined),
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) => value!.isEmpty ? 'Please enter email' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _passwordController,
                          decoration: AppTColors.inputDecoration('Password', Icons.lock_outline_rounded),
                          obscureText: true,
                          validator: (value) => value!.isEmpty ? 'Please enter password' : null,
                        ),
                        
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            // ------------------------------------------------
                            // UPDATED ONPRESSED HANDLER
                            // ------------------------------------------------
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>ResetPasswordScreen()));
                            },
                            child: const Text('Forgot Password?', style: TextStyle(color: AppTColors.primaryGreen)),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Login Button
                        ElevatedButton(
                          onPressed: authProvider.isLoading ? null : _login,
                          style: AppTColors.primaryButtonStyle,
                          child: authProvider.isLoading
                              ? const SizedBox(
                                  height: 24, 
                                  width: 24, 
                                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                                )
                              : Text('Login',style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Register Link
                        if (isCitizen) 
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('Don\'t have an account? ', style: AppTColors.bodyText),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                                  );
                                },
                                child: const Text(
                                  'Register',
                                  style: TextStyle(
                                    color: AppTColors.primaryGreen,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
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