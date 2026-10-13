import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../core/constants.dart';

class TaskProvider with ChangeNotifier {
  bool _isLoading = false;
  List<dynamic> _tasks = [];

  bool get isLoading => _isLoading;
  List<dynamic> get tasks => _tasks;

  Future<void> fetchTasks(String employeeId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('${AppConstants.employeeTasks}/$employeeId'),
      );
      print(response);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is List) {
          _tasks = data;
        } else if (data['tasks'] != null) {
          _tasks = data['tasks'];
        } else {
          // Check based on Postman "EmployeeId For get All Assigned Task"
          // It seems it might be wrapped.
          _tasks = [];
        }
      }
    } catch (e) {
      debugPrint('Error fetching tasks: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateTaskStatus(String taskId, String status) async {
    _isLoading = true;
    notifyListeners();

    try {
      final url = Uri.parse('${AppConstants.updateTaskStatus}/$taskId');
      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'status': status}),
      );

      if (response.statusCode == 200) {
        // Find task and update locally
        final index = _tasks.indexWhere((t) => t['_id'] == taskId);
        if (index != -1) {
          _tasks[index]['status'] = status;
        }
        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Error updating task: $e');
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }
}
