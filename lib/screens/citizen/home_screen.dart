
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../providers/auth_provider.dart';
import '../../providers/payment_provider.dart';
import '../../providers/historyprovider.dart';
import '../../core/app_theme.dart';

class CitizenHomeScreen extends StatefulWidget {
  const CitizenHomeScreen({super.key});

  @override
  State<CitizenHomeScreen> createState() => _CitizenHomeScreenState();
}

class _CitizenHomeScreenState extends State<CitizenHomeScreen> with SingleTickerProviderStateMixin {
  bool _isLoading = false;
  bool _hasPaid = false;
  
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchUserDataAndStatus();
    });

    _pulseController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500))
      ..repeat(reverse: true);
    
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  ImageProvider? _getProfileImage(String? base64String) {
    if (base64String == null || base64String.isEmpty) return null;

    try {
      String cleanBase64 = base64String;
      if (base64String.contains(',')) {
        cleanBase64 = base64String.split(',').last;
      }
      
      final bytes = base64Decode(cleanBase64);
      return MemoryImage(bytes);
    } catch (e) {
      debugPrint("Error decoding profile image: $e");
      return null;
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _fetchUserDataAndStatus() async {
     final authProvider = Provider.of<AuthProvider>(context, listen: false);
     final userId = authProvider.user?.id;

     if (userId != null) {
       await Provider.of<HistoryProvider>(context, listen: false).fetchCitizenHistory(userId);
       
       if (mounted) {
         final paid = await Provider.of<PaymentProvider>(context, listen: false).hasPaidThisMonth(userId);
         setState(() {
           _hasPaid = paid;
         });
       }
     }
  }

  // --- NEW: Dialog Logic ---
  void _showPaymentConfirmation() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text(
            "Confirm Waste Collection",
            style: TextStyle(color: AppTColors.darkText, fontWeight: FontWeight.bold),
          ),
          content: const Text(
            "Has waste been added and ready for collection?",
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            // Cancel Button
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            // Submit Button
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                _makePayment(); // Proceed to payment
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTColors.primaryGreen,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text("Submit", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  Future<void> _makePayment() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final userId = authProvider.user?.id;
    if (userId == null) return;

    setState(() => _isLoading = true);
    final success = await Provider.of<PaymentProvider>(context, listen: false)
        .makePayment(userId: userId, method: 'UPI');
    setState(() => _isLoading = false);

    if (success) {
      setState(() => _hasPaid = true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Payment Successful! Thank you.'), backgroundColor: AppTColors.primaryGreen),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final historyProvider = Provider.of<HistoryProvider>(context);
    final user = historyProvider.citizenData; 
    final isLoading = historyProvider.isLoading;

    if (isLoading && user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: AppTColors.primaryGreen)));
    }
    
    final String name = user?.name ?? 'User';
    final String userId = user?.id ?? 'Unknown';
    final String address = user?.address ?? 'Address not set';
    final String phone = user?.phone ?? 'Not set';
    final String email = user?.email ?? 'Not set';

    final String qrTableData = 
        "--- ECO CARD IDENTITY ---\n" +
        "ID      : $userId\n" +
        "NAME    : $name\n" +
        "PHONE   : $phone\n" +
        "EMAIL   : $email\n" +
        "ADDRESS : $address\n" +
        "STATUS  : ${_hasPaid ? 'PAID' : 'PENDING'}\n" +
        "-------------------------";

    final ImageProvider? profileImageProvider = _getProfileImage(user?.profileImage);

    return Scaffold(
      backgroundColor: AppTColors.backgroundWhite,
      appBar: AppBar(
        title: const Text('Eco Snap', style: TextStyle(color: AppTColors.darkText, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTColors.primaryGreen, width: 2),
                  ),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: AppTColors.lightGreen,
                    backgroundImage: profileImageProvider,
                    child: profileImageProvider == null
                        ? Text(
                            name.isNotEmpty ? name[0].toUpperCase() : 'U', 
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTColors.darkGreen)
                          )
                        : null,
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hello,', style: AppTColors.subtext),
                    Text(name, style: AppTColors.heading2),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),

            // QR Card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: AppTColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: AppTColors.primaryGreen.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('My Eco ID', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                        Icon(Icons.eco, color: Colors.white.withOpacity(0.8)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                      child: QrImageView(
                        data: qrTableData,
                        version: QrVersions.auto,
                        size: 200.0,
                        foregroundColor: Colors.black,
                        errorCorrectionLevel: QrErrorCorrectLevel.M,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text('Scan to view full citizen details', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Address Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: AppTColors.lightGreen, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.location_on, color: AppTColors.darkGreen),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Registered Address", style: TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(height: 4),
                        Text(address, style: const TextStyle(fontWeight: FontWeight.w600, color: AppTColors.darkText)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
           
            const SizedBox(height: 32),

            // Payment Button
            ScaleTransition(
              scale: _hasPaid ? const AlwaysStoppedAnimation(1.0) : _pulseAnimation,
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  // UPDATED: Now calls _showPaymentConfirmation instead of _makePayment directly
                  onPressed: _hasPaid || _isLoading ? null : _showPaymentConfirmation,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _hasPaid ? Colors.grey.shade200 : AppTColors.primaryGreen,
                    foregroundColor: _hasPaid ? Colors.grey : Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: _isLoading 
                      ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white))
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(_hasPaid ? Icons.check_circle : Icons.payment, color: _hasPaid ? Colors.grey : Colors.white),
                            const SizedBox(width: 12),
                            Text(_hasPaid ? 'Fee Paid for Month' : 'Pay Monthly Fee (₹100)',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}