import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../core/constants.dart';

class WasteProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<bool> createWasteRequest({
    required String userId,
    required String classification,
    required String imagePath,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      var request = http.MultipartRequest('POST', Uri.parse(AppConstants.wasteRequest));
      request.fields['userId'] = userId;
      request.fields['classification'] = classification;
      
      // Ensure file exists
      if (imagePath.isNotEmpty) {
        request.files.add(await http.MultipartFile.fromPath('image', imagePath));
      }

      print('Sending Waste Request: ${request.fields}');

      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      print('Waste Request Response: ${response.statusCode} - $responseBody');

      if (response.statusCode == 201 || response.statusCode == 200) {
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
}
