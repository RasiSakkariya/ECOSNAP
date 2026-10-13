import 'dart:convert';
import 'package:flutter/material.dart';

class HistoryResponse {
  final UserDetail? user;
  final List<HistoryItem> historyItems;

  HistoryResponse({this.user, required this.historyItems});

  factory HistoryResponse.fromJson(Map<String, dynamic> json) {
    List<HistoryItem> items = [];

    // Parse History Object
    if (json['history'] != null) {
      final historyData = json['history'];

      // 1. Parse Waste Requests
      if (historyData['wasteRequests'] != null) {
        for (var item in historyData['wasteRequests']) {
          items.add(HistoryItem.fromJson(item, isDonation: false));
        }
      }

      // 2. Parse Donations
      if (historyData['donations'] != null) {
        for (var item in historyData['donations']) {
          items.add(HistoryItem.fromJson(item, isDonation: true));
        }
      }
    }

    // Sort by Date (Newest first)
    items.sort((a, b) => b.date.compareTo(a.date));

    return HistoryResponse(
      user: json['user'] != null ? UserDetail.fromJson(json['user']) : null,
      historyItems: items,
    );
  }
}

// Unified class for both Waste and Donations
// class HistoryItem {
//   final String id;
//   final String status;
//   final String typeLabel; // e.g. "Plastic Request" or "Food Donation"
//   final DateTime date;
//   final bool isDonation;
  
//   HistoryItem({
//     required this.id,
//     required this.status,
//     required this.typeLabel,
//     required this.date,
//     required this.isDonation,
//   });

//   factory HistoryItem.fromJson(Map<String, dynamic> json, {required bool isDonation}) {
//     // Determine Date (API uses 'collectionDate' or 'createdAt')
//     String dateStr = json['collectionDate'] ?? json['createdAt'] ?? DateTime.now().toIso8601String();
    
//     // Determine Label
//     String label = isDonation ? "Donation" : "Waste Collection";
//     if (json['wasteType'] != null) label = "${json['wasteType']} Collection";
//     if (json['itemType'] != null) label = "${json['itemType']} Donation";

//     return HistoryItem(
//       id: json['_id'] ?? '',
//       status: json['status'] ?? 'Pending',
//       typeLabel: label,
//       date: DateTime.parse(dateStr),
//       isDonation: isDonation,
//     );
//   }
// }
class HistoryItem {
  final String id;
  final DateTime date;
  final String status;
  final String typeLabel;
  final bool isDonation;
  // 1. Add this field
  final String? employeeId; 

  HistoryItem({
    required this.id,
    required this.date,
    required this.status,
    required this.typeLabel,
    required this.isDonation,
    // 2. Add to constructor
    this.employeeId, 
  });

  factory HistoryItem.fromJson(Map<String, dynamic> json, {required bool isDonation}) {
    // Helper to safely parse date
    DateTime parseDate(String? dateStr) {
      if (dateStr == null) return DateTime.now();
      return DateTime.tryParse(dateStr) ?? DateTime.now();
    }

    // Helper to safely get Employee ID
    // Sometimes API returns it as an object (populated) or just a string
    String? parseEmployeeId(dynamic empData) {
      if (empData == null) return null;
      if (empData is String) return empData;
      if (empData is Map) return empData['_id']?.toString();
      return null;
    }

    return HistoryItem(
      id: json['_id'] ?? '',
      // Use scheduledDate for Waste, collectionDate for Donation
      date: parseDate(isDonation ? json['collectionDate'] : json['scheduledDate']),
      status: json['status'] ?? 'pending',
      typeLabel: isDonation 
          ? (json['itemType'] ?? 'Donation') 
          : (json['classification'] ?? 'Waste'),
      isDonation: isDonation,
      // 3. Extract logic
      employeeId: parseEmployeeId(json['employeeId']), 
    );
  }
}

class UserDetail {
  final String id;
  final String name;
  final String email;
  final String role;
  final String address;
  final String? profileImage;
  final String? phone;
  final String? employeeId;
  final List<String>? coordinates;

  UserDetail({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.address,
    this.profileImage,
    this.phone,
    this.employeeId,
    this.coordinates,
  });

  factory UserDetail.fromJson(Map<String, dynamic> json) {
    return UserDetail(
      id: json['_id'] ?? '',
      name: json['name'] ?? 'User',
      email: json['email'] ?? '',
      role: json['role'] ?? 'citizen',
      address: json['address'] ?? 'Not set',
      profileImage: json['profileImage'],
      phone: json['phone'],
      employeeId: json['employeeId'],
      coordinates: json['coordinates'] != null ? List<String>.from(json['coordinates']) : null,
    );
  }
}