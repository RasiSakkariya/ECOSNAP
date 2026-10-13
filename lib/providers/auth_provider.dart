import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants.dart';
import '../data/models/user_model.dart';

enum UserRole { citizen, worker }

class AuthProvider with ChangeNotifier {
  UserModel? _user;
  String? _token;
  bool _isLoading = false;

  UserModel? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _token != null;

  UserRole _selectedRole = UserRole.citizen;
  UserRole get selectedRole => _selectedRole;

  void setRole(UserRole role) {
    _selectedRole = role;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse(AppConstants.login),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("Login Response: $data"); // Debug print

        _token = data['token'];
        
        if (data['user'] != null) {
             _user = UserModel.fromJson(data['user']);
        } else if (data['data'] != null && data['data']['user'] != null) {
             _user = UserModel.fromJson(data['data']['user']);
        } else {
             // Fallback: try to parse the whole data as user if no 'user' key
             try {
                _user = UserModel.fromJson(data);
             } catch (_) {
                print("Failed to parse user from login response");
             }
        }
        
        final prefs = await SharedPreferences.getInstance();
        if (_token != null) await prefs.setString('token', _token!);
        if (_user != null) await prefs.setString('user', jsonEncode(_user!.toJson()));
        
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        print("Login Failed: ${response.body}");
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String address,
    required String coordinates,
    String? profileImagePath,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      var request = http.MultipartRequest('POST', Uri.parse(AppConstants.register));
      request.fields['name'] = name;
      request.fields['phone'] = phone; // Add phone to request
      request.fields['email'] = email;
      request.fields['password'] = password;
      request.fields['address'] = address;
      request.fields['coordinates'] = coordinates;
      
      if (profileImagePath != null) {
        request.files.add(await http.MultipartFile.fromPath('profileImage', profileImagePath));
      }

      final response = await request.send();

      if (response.statusCode == 201 || response.statusCode == 200) {
        // Manually set user data on successful registration so we don't need immediate login to see basic details
        _user = UserModel(
          id: '', // ID might not be returned in registration, user usually needs to login
          name: name,
          email: email,
          role: 'citizen',
          phone: phone, // Set phone in local user object
          address: address,
          coordinates: coordinates,
          profileImage: profileImagePath
        );
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
 Future<bool> updateUserProfile({
  required String userId,
  required String name,
  required String email,
  required String address,
  required List<double> coordinates,
  required String? profileImage,
}) async {
  try {
    final response = await http.put(
      Uri.parse('https://eco-snap-delta.vercel.app/api/users/$userId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "name": name,
        "email": email,
        "address": address,
        "coordinates": coordinates, // API expects [lat, lng]
        "profileImage": profileImage,
      }),
    );

    return response.statusCode == 200;
  } catch (e) {
    debugPrint("Update Error: $e");
    return false;
  }
}
  Future<void> logout() async {
    _user = null;
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }

  Future<void> checkAuth() async {
    final prefs = await SharedPreferences.getInstance();
    final hasToken = prefs.containsKey('token');
    final hasUser = prefs.containsKey('user');
    print('[checkAuth] hasToken: $hasToken | hasUser: $hasUser');

    if (hasToken && hasUser) {
      _token = prefs.getString('token');
      try {
        final userData = jsonDecode(prefs.getString('user')!);
        // Ensure address is preserved if it exists in local storage
        if (userData['address'] == null && _user?.address != null) {
          userData['address'] = _user!.address;
        }
        _user = UserModel.fromJson(userData);
        print('[checkAuth] User loaded: ${_user?.email} | Role: ${_user?.role}');
      } catch (e) {
        print('[checkAuth] Error parsing user, logging out: $e');
        await logout();
      }
      notifyListeners();
    } else {
      print('[checkAuth] No saved session found.');
    }
  }
}
