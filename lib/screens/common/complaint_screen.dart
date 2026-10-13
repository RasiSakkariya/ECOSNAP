import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../core/constants.dart';
import '../../providers/auth_provider.dart';

class ComplaintScreen extends StatefulWidget {
  final bool isUser; // true for User complaining against Employee
  final String targetId; // The ID of the person being reported
  final String requestId; // The Waste Request ID
  
  const ComplaintScreen({
    super.key, 
    required this.isUser, 
    required this.targetId, 
    required this.requestId
  });

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();
  bool _isLoading = false;

  Future<void> _submitComplaint() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      // Use your specific Vercel URL here if AppConstants isn't updated
      final url = 'https://eco-snap-delta.vercel.app/api/complaints/user';
      
      try {
        final body = {
          "userId": widget.isUser ? authProvider.user!.id : widget.targetId,
          "employeeId": widget.isUser ? widget.targetId : authProvider.user!.id,
          "wasteRequestId": widget.requestId,
          "description": _descriptionController.text.trim(),
          "complaintType": widget.isUser ? "user-against-employee" : "employee-against-user"
        };

        final response = await http.post(
          Uri.parse(url),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(body),
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
            if (!mounted) return;
            _showFeedbackDialog("Success", "Complaint submitted successfully.");
        } else {
             if (!mounted) return;
             final error = jsonDecode(response.body);
             _showFeedbackDialog("Failed", error['message'] ?? "Could not submit complaint.");
        }
      } catch (e) {
         if (!mounted) return;
         _showFeedbackDialog("Error", "Something went wrong. Please try again.");
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  void _showFeedbackDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx); // Close Dialog
              if (title == "Success") Navigator.pop(context); // Go back to History
            }, 
            child: const Text("OK")
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('File a Complaint'),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Provide details about the issue",
                style: TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800]
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Please describe what went wrong. Our team will investigate this report.",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              
              // ONLY SHOWING DESCRIPTION
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  hintText: 'Enter your complaint description here...',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                maxLines: 6,
                validator: (v) => v!.isEmpty ? 'Please enter a description' : null,
              ),
              
              const Spacer(), // Pushes button to bottom
              
              ElevatedButton(
                onPressed: _isLoading ? null : _submitComplaint,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)
                    )
                ),
                child: _isLoading 
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) 
                  : const Text('Submit Complaint', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}