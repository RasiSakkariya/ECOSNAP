import 'dart:convert';

import 'package:eco_snap/data/models/historymodel.dart';
import 'package:eco_snap/data/models/workerhistorymodel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HistoryProvider with ChangeNotifier {

  // Citizen Data
  UserDetail? _citizenData;
  List<HistoryItem> _citizenHistory = [];
  
  // Worker Data
  UserDetail? _workerData;
  List<HistoryItem> _workerHistory = [];

  bool _isLoading = false;
  String? _error;

  // Getters
  UserDetail? get citizenData => _citizenData;
  List<HistoryItem> get citizenHistory => _citizenHistory;
  
  UserDetail? get workerData => _workerData;
  List<HistoryItem> get workerHistory => _workerHistory;

  // Legacy getters (optional, for backward compatibility during refactor, but better to update calls)
  // UserDetail? get userData => _citizenData; 
  // List<HistoryItem> get history => _citizenHistory;

  bool get isLoading => _isLoading;
  String? get error => _error;
   WorkerHistoryResponse? _data;

  String _errorMessage = '';

  // Getters
  WorkerHistoryResponse? get data => _data;
  WorkerProfile? get workerProfile => _data?.user; // Helper to get user details directly
 
  String get errorMessage => _errorMessage;

  // Fetch Citizen History
  Future<void> fetchCitizenHistory(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final url = Uri.parse('https://eco-snap-delta.vercel.app/api/users/$userId/history');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final historyResponse = HistoryResponse.fromJson(data);
        
        _citizenData = historyResponse.user;
        _citizenHistory = historyResponse.historyItems; 
      } else {
        _error = "Failed to load citizen history: ${response.statusCode}";
      }
    } catch (e) {
      _error = "Error connecting to server: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Fetch Worker History


  
  Future<void> fetchWorkerHistory(String userId) async {
    final url = 'https://eco-snap-delta.vercel.app/api/users/$userId/history';
    
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final decodedData = json.decode(response.body);
        _data = WorkerHistoryResponse.fromJson(decodedData);
      } else {
        _errorMessage = 'Failed to load history. Status: ${response.statusCode}';
        debugPrint(_errorMessage);
      }
    } catch (error) {
      _errorMessage = 'Error fetching data: $error';
      debugPrint(_errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

  Future<bool> submitComplaint({
    required String userId,
    required String employeeId,
    required String wasteRequestId,
    required String description,
    required String complaintType,
  }) async {
    _isSubmitting = true;
    notifyListeners();

    final url = Uri.parse('https://eco-snap-delta.vercel.app/api/complaints/user');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "userId": userId,
          "employeeId": employeeId,
          "wasteRequestId": wasteRequestId,
          "description": description,
          "complaintType": complaintType,
        }),
      );

      _isSubmitting = false;
      notifyListeners();

      if (response.statusCode == 201 || response.statusCode == 200) {
        return true;
      } else {
        debugPrint("Complaint Error: ${response.body}");
        return false;
      }
    } catch (e) {
      _isSubmitting = false;
      notifyListeners();
      debugPrint("Complaint Exception: $e");
      return false;
    }
  }
  
  // ... existing fetch methods ...
}


  // Clear data (useful on logout)
 