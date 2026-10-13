// class WorkerHistoryResponse {
//   final WorkerProfile? user;
//   final Map<String, dynamic>? history;

//   WorkerHistoryResponse({this.user, this.history});

//   factory WorkerHistoryResponse.fromJson(Map<String, dynamic> json) {
//     return WorkerHistoryResponse(
//       user: json['user'] != null ? WorkerProfile.fromJson(json['user']) : null,
//       history: json['history'],
//     );
//   }
// }

// class WorkerProfile {
//   final String id;
//   final String name;
//   final String email;
//   final String? phone;
//   final String? address; // Made nullable to be safe
//   final String? profileImage;
//   final String? employeeId;

//   WorkerProfile({
//     required this.id,
//     required this.name,
//     required this.email,
//     this.phone,
//     this.address,
//     this.profileImage,
//     this.employeeId,
//   });

//   factory WorkerProfile.fromJson(Map<String, dynamic> json) {
//     return WorkerProfile(
//       id: json['_id'] ?? '',
//       name: json['name'] ?? 'Worker',
//       email: json['email'] ?? '',
//       phone: json['phone']?.toString(), // Safely convert to string
//       address: json['address']?.toString(), // Safely convert to string
//       profileImage: json['profileImage'],
//       employeeId: json['employeeId'],
//     );
//   }
// }
import 'dart:convert';

class WorkerHistoryResponse {
  final WorkerProfile? user;
  final Map<String, dynamic>? history;

  WorkerHistoryResponse({this.user, this.history});

  factory WorkerHistoryResponse.fromJson(Map<String, dynamic> json) {
    return WorkerHistoryResponse(
      user: json['user'] != null ? WorkerProfile.fromJson(json['user']) : null,
      history: json['history'],
    );
  }

  // Helper method to get the list of tasks safely from the history map
  List<HistoryTask> get completedTasks {
    if (history == null || history!['completedTasks'] == null) return [];
    final List tasksList = history!['completedTasks'];
    return tasksList.map((item) => HistoryTask.fromJson(item)).toList();
  }
}

class WorkerProfile {
  final String? id;
  final String name;
  final String email;
  final String? phone;
  final String? address;
  final String? profileImage;
  final String? employeeId;

  WorkerProfile({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.address,
    this.profileImage,
    this.employeeId,
  });

  factory WorkerProfile.fromJson(Map<String, dynamic> json) {
    return WorkerProfile(
       id: json['_id'] ?? json['id'], 
      name: json['name'] ?? 'Worker',
      email: json['email'] ?? '',
      phone: json['phone']?.toString(),
      address: json['address']?.toString(),
      profileImage: json['profileImage'],
      employeeId: json['employeeId']?.toString(),
    );
  }
}

// Helper model to parse individual tasks inside the history map
class HistoryTask {
  final String id;
  final String status;
  final String wasteType;
  final String customerName;
  final String? completedAt;

  HistoryTask({
    required this.id,
    required this.status,
    required this.wasteType,
    required this.customerName,
    this.completedAt,
  });

  factory HistoryTask.fromJson(Map<String, dynamic> json) {
    return HistoryTask(
      id: json['_id'] ?? '',
      status: json['status'] ?? 'completed',
      wasteType: json['requestId']?['classification'] ?? 'General Waste',
      customerName: json['requestId']?['userId']?['name'] ?? 'Unknown Customer',
      completedAt: json['completedAt'],
    );
  }
}