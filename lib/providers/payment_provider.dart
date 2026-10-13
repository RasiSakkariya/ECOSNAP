import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../core/constants.dart';

class PaymentProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Check if user has paid this month
  Future<bool> hasPaidThisMonth(String userId) async {
    // There is no specific API to "check", but /api/payments/user/{userId} returns history.
    // We can filter locally.
    try {
      final response = await http.get(Uri.parse('${AppConstants.paymentStatus}/$userId'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Assuming data is a list of payments
        if (data is List) {
           final now = DateTime.now();
           for (var payment in data) {
             // Check date
             if (payment['createdAt'] != null) {
                final date = DateTime.parse(payment['createdAt']);
                if (date.year == now.year && date.month == now.month) {
                   return true;
                }
             }
           }
        }
      }
    } catch (e) {
      debugPrint('Error checking payment: $e');
    }
    return false;
  }

  Future<bool> makePayment({required String userId, required String method}) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse(AppConstants.makePayment),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'userId': userId,
          'paymentMethod': method,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Error making payment: $e');
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }
}
