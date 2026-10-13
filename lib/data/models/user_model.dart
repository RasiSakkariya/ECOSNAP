import 'dart:convert';
import 'package:flutter/material.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? profileImage;
  final String? address;
  final String? phone;
  final String? employeeId;
  final String? coordinates; // "[lat, long]"

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.profileImage,
    this.address,
    this.phone,
    this.employeeId,
    this.coordinates,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Safely parse coordinates — API may return a List or a String
    String? coords;
    final rawCoords = json['coordinates'];
    if (rawCoords != null) {
      if (rawCoords is List) {
        coords = rawCoords.join(','); // e.g. "12.9,77.5"
      } else {
        coords = rawCoords.toString();
      }
    }

    return UserModel(
      id: json['_id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      role: json['role']?.toString() ?? 'citizen',
      profileImage: json['profileImage']?.toString(),
      address: json['address']?.toString(),
      phone: json['phone']?.toString(),
      employeeId: json['employeeId']?.toString(),
      coordinates: coords,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'role': role,
      'profileImage': profileImage,
      'address': address,
      'phone': phone,
      'employeeId': employeeId,
      'coordinates': coordinates,
    };
  }

  ImageProvider? get imageProvider {
    if (profileImage == null || profileImage!.isEmpty) return null;
    
    if (profileImage!.startsWith('http')) {
      return NetworkImage(profileImage!);
    } else {
      try {
        // Handle Base64 string (remove header if present)
        String base64String = profileImage!;
        if (base64String.contains(',')) {
          base64String = base64String.split(',').last;
        }
        return MemoryImage(base64Decode(base64String));
      } catch (e) {
        debugPrint('Error decoding base64 image: $e');
        return null;
      }
    }
  }
}
