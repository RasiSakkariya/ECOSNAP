import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../core/constants.dart';
import '../../data/models/user_model.dart';


class ProfileProvider with ChangeNotifier {
  UserModel? _user;
  bool _isLoading = false;
  
  UserModel? get user => _user;
  bool get isLoading => _isLoading;

  Future<void> fetchProfile(String userId, String token) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('${AppConstants.baseUrl}/users/$userId'),
      );
      
      // Note: Postman "Get UserDetails And History" is /api/users/{id}/history? 
      // Or maybe just /api/users/{id}? 
      // Postman "View All Users" is /api/users/citizens.
      // Let's assume fetching own profile might be needed or we just use AuthProvider's user.
      // But typically we want to refresh it. 
      // Let's use AuthProvider's user for now and just have a way to update it.
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['user'] != null) {
          _user = UserModel.fromJson(data['user']);
        } else if (data['data'] != null && data['data']['user'] != null) {
          _user = UserModel.fromJson(data['data']['user']);
        } else {
           try {
             _user = UserModel.fromJson(data);
           } catch (_) {}
        }
      }
    } catch (e) {
      // Error handling
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch History (Waste + Donation?)
  // Postman has "Get UserDetails And History" -> /api/users/{id}/history
  List<dynamic> _history = [];
  List<dynamic> get history => _history;

  Future<void> fetchHistory(String userId) async {
    _isLoading = true;
    notifyListeners();
    
    try {
        final url = Uri.parse('${AppConstants.baseUrl}/users/$userId/history');
        final response = await http.get(url);
        
        if (response.statusCode == 200) {
             final data = jsonDecode(response.body);
             if (data is List) {
                 _history = data;
             } else if (data['history'] != null) {
                 _history = data['history'];
             }
        }
    } catch (e) {
        debugPrint('Error fetching history: $e');
    } finally {
        _isLoading = false;
        notifyListeners();
    }
  }
  // Fetch Specific User Details (for Worker scanning QR)
  UserModel? _scannedUser;
  UserModel? get scannedUser => _scannedUser;

  Future<UserModel?> fetchUserDetails(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Assuming GET /api/users/{id} returns user details
      final response = await http.get(Uri.parse('${AppConstants.baseUrl}/users/$userId'));
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['user'] != null) {
           _scannedUser = UserModel.fromJson(data['user']);
           return _scannedUser;
        } else {
           // Fallback if structure is different or direct object
           try {
             _scannedUser = UserModel.fromJson(data);
             return _scannedUser;
           } catch (_) {}
        }
      }
    } catch (e) {
      debugPrint('Error fetching user details: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return null;
  }
}
