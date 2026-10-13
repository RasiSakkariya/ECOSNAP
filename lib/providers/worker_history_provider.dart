// // import 'dart:convert';

// // import 'package:eco_snap/data/models/workerhistorymodel.dart';
// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;


// // class WorkerHistoryProvider with ChangeNotifier {
// //   WorkerHistoryResponse? _data;
// //   bool _isLoading = false;
// //   String _errorMessage = '';

// //   // --- GETTERS ---
// //   bool get isLoading => _isLoading;
// //   String get errorMessage => _errorMessage;
  
// //   // This is the specific Getter your screen is looking for:
// //   WorkerProfile? get workerData => _data?.user; 

// //   Future<void> fetchWorkerHistory(String userId) async {
// //     final url = 'https://eco-snap-delta.vercel.app/api/users/$userId/history';
    
// //     _isLoading = true;
// //     notifyListeners();

// //     try {
// //       final response = await http.get(Uri.parse(url));

// //       if (response.statusCode == 200) {
// //         final decodedData = json.decode(response.body);
// //         _data = WorkerHistoryResponse.fromJson(decodedData);
// //       } else {
// //         _errorMessage = 'Failed to load history. Status: ${response.statusCode}';
// //         debugPrint(_errorMessage);
// //       }
// //     } catch (error) {
// //       _errorMessage = 'Error fetching data: $error';
// //       debugPrint(_errorMessage);
// //     } finally {
// //       _isLoading = false;
// //       notifyListeners();
// //     }
// //   }
// // }
// import 'dart:convert';
// import 'package:eco_snap/data/models/workerhistorymodel.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;


// class HistoryProvider with ChangeNotifier {
//   WorkerHistoryResponse? _data;
//   bool _isLoading = false;
//   String _errorMessage = '';

//   WorkerHistoryResponse? get data => _data;
//   bool get isLoading => _isLoading;
//   String get errorMessage => _errorMessage;

//   Future<void> fetchWorkerHistory(String userId) async {
//     final url = 'https://eco-snap-delta.vercel.app/api/users/$userId/history';
    
//     _isLoading = true;
//     _errorMessage = '';
//     notifyListeners();

//     try {
//       final response = await http.get(Uri.parse(url));

//       if (response.statusCode == 200) {
//         final decodedData = json.decode(response.body);
//         // This line matches your request
//         _data = WorkerHistoryResponse.fromJson(decodedData);
//       } else {
//         _errorMessage = 'Failed to load history. Status: ${response.statusCode}';
//         debugPrint(_errorMessage);
//       }
//     } catch (error) {
//       _errorMessage = 'Error fetching data: $error';
//       debugPrint(_errorMessage);
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
// }
import 'dart:convert';
import 'package:eco_snap/data/models/workerhistorymodel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
// Ensure your model file is imported here

class WorkerHistoryProvider with ChangeNotifier {
  WorkerHistoryResponse? _data;
  bool _isLoading = false;
  String _errorMessage = '';

  WorkerHistoryResponse? get data => _data;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> fetchWorkerHistory(String userId) async {
  final url = 'https://eco-snap-delta.vercel.app/api/users/$userId/history';
  print("Fetching history from: $url"); // DEBUG

  _isLoading = true;
  notifyListeners();

  try {
    final response = await http.get(Uri.parse(url));
    print("Response Status: ${response.statusCode}"); // DEBUG
    print("Response Body: ${response.body}"); // DEBUG

    if (response.statusCode == 200) {
      final Map<String, dynamic> decodedData = json.decode(response.body);
      _data = WorkerHistoryResponse.fromJson(decodedData);
      _errorMessage = '';
    } else {
      _errorMessage = 'Server error: ${response.statusCode}';
    }
  } catch (error) {
    print("Fetch Error: $error"); // DEBUG
    _errorMessage = 'Connection error: $error';
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}
}