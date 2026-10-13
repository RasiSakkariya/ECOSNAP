import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../core/app_theme.dart'; // Ensure this import path is correct

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // State to manage the UI flow
  bool _isEmailVerified = false; // Controls visibility of password field
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Step 1: Logic to "Verify" email locally or via API
  Future<void> _verifyEmail() async {
    if (_emailController.text.trim().isEmpty || !_emailController.text.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text("Please enter a valid email address first.",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),), 
        
        backgroundColor: Colors.red,
        
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // NOTE: Since we only have the 'forgot-password' API (which updates data),
    // and not a 'check-email' API, we simulate the verification here.
    // If you get a specific API to check email existence later (e.g. /api/users/check), 
    // call it here.
    
    await Future.delayed(const Duration(seconds: 1)); // Simulate network check

    if (mounted) {
      setState(() {
        _isLoading = false;
        _isEmailVerified = true; // This reveals the password field
      });
    }
  }

  // Step 2: Final API Call to Update Password
  Future<void> _resetPassword() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final url = Uri.parse('https://eco-snap-delta.vercel.app/api/users/forgot-password');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "email": _emailController.text.trim(),
          "newPassword": _passwordController.text.trim()
        }),
      );

      setState(() {
        _isLoading = false;
      });

      if (response.statusCode == 200) {
        if (mounted) {
          // Success
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Password updated successfully! Please Login.",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
              backgroundColor: AppTColors.primaryGreen,
              behavior: SnackBarBehavior.floating,
            ),
          );
          Navigator.pop(context); // Go back to Login Screen
        }
      } else {
        // Handle Error (e.g., User not found in DB)
        if (mounted) {
          final body = jsonDecode(response.body);
          final errorMsg = body['message'] ?? "Failed to update password";
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(errorMsg,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Reset Password"),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Icon
              Center(
                child: Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: AppTColors.lightGreen.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.lock_reset, size: 50, color: AppTColors.primaryGreen),
                ),
              ),
              const SizedBox(height: 30),

              // Title
              Text(
                _isEmailVerified ? "Create New Password" : "Forgot Password?",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                _isEmailVerified 
                  ? "Please enter your new password below."
                  : "Enter your email address to verify your account.",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 30),

              // --- FIELD 1: EMAIL (Always Visible, but disabled after verify) ---
              TextFormField(
                controller: _emailController,
                enabled: !_isEmailVerified, // Disable editing after verification
                decoration: InputDecoration(
                  labelText: "Email Address",
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  suffixIcon: _isEmailVerified 
                      ? const Icon(Icons.check_circle, color: Colors.green) 
                      : null,
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),

              // --- BUTTON 1: VERIFY EMAIL ---
              if (!_isEmailVerified)
                ElevatedButton(
                  onPressed: _isLoading ? null : _verifyEmail,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTColors.primaryGreen,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isLoading
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Text("Verify Email", style: TextStyle(fontSize: 16, color: Colors.white)),
                ),

              // --- SECTION 2: NEW PASSWORD (Only shows if verified) ---
              if (_isEmailVerified) ...[
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: "New Password",
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  obscureText: true,
                  validator: (value) => (value == null || value.length < 6) 
                      ? "Password must be at least 6 characters" 
                      : null,
                ),
                const SizedBox(height: 30),

                // --- BUTTON 2: RESET PASSWORD ---
                ElevatedButton(
                  onPressed: _isLoading ? null : _resetPassword,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTColors.primaryGreen,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isLoading
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Text("Update Password", style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
                
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _isEmailVerified = false; // Let user change email if they made a mistake
                    });
                  }, 
                  child: const Text("Change Email", style: TextStyle(color: Colors.grey))
                )
              ]
            ],
          ),
        ),
      ),
    );
  }
}