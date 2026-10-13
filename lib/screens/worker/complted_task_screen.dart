// import 'dart:convert'; // Required for base64Decode
// import 'dart:typed_data'; // Required for Uint8List
// import 'package:eco_snap/core/app_theme.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:provider/provider.dart';
// import '../../providers/profile_provider.dart'; 

// class CompletedTaskScreen extends StatefulWidget {
//   const CompletedTaskScreen({super.key});

//   @override
//   State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
// }

// class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
//   // Local state variables
//   List<dynamic> _allTasks = [];
//   bool _isLoading = true;
//   String _errorMessage = '';
  
//   // Store the current employee ID
//   String? _currentEmployeeId;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _initFetch();
//     });
//   }

//   Future<void> _initFetch() async {
//     try {
//       final profileProv = Provider.of<ProfileProvider>(context, listen: false);
//       _currentEmployeeId = profileProv.user?.id;
//     } catch (e) {
//       print("Provider not found: $e");
//     }

//     // FALLBACK ID (From your URL)
//     if (_currentEmployeeId == null) {
//       _currentEmployeeId = "69a005b68b430cce48459461"; 
//     }

//     if (_currentEmployeeId != null) {
//       fetchTasks(_currentEmployeeId!);
//     } else {
//       setState(() {
//         _errorMessage = "Employee ID is missing.";
//         _isLoading = false;
//       });
//     }
//   }

//   Future<void> fetchTasks(String employeeId) async {
//     final url = Uri.parse('https://eco-snap-delta.vercel.app/api/tasks/employee/$employeeId');

//     try {
//       final response = await http.get(url);

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         if (data is List) {
//           setState(() {
//             _allTasks = data;
//             _isLoading = false;
//           });
//         } else {
//           setState(() {
//             _errorMessage = "Unexpected API format";
//             _isLoading = false;
//           });
//         }
//       } else {
//         setState(() {
//           _errorMessage = "Failed to load tasks (${response.statusCode})";
//           _isLoading = false;
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _errorMessage = "Connection Error: $e";
//         _isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         title: const Text("Worker Tasks"),
//         elevation: 0,
//       ),
//       body: _buildBody(),
//     );
//   }

//   Widget _buildBody() {
//     if (_isLoading) return const Center(child: CircularProgressIndicator());
//     if (_errorMessage.isNotEmpty) return Center(child: Text(_errorMessage, style: const TextStyle(color: Colors.red)));
//     if (_allTasks.isEmpty) return const Center(child: Text("No tasks found."));

//     final assignedTasks = _allTasks.where((t) => t['status'] == 'assigned').toList();
//     final completedTasks = _allTasks.where((t) => t['status'] == 'completed').toList();

//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (assignedTasks.isNotEmpty) ...[
//             _buildSectionHeader("Assigned Tasks", Colors.orange),
//             ...assignedTasks.map((task) => _buildTaskCard(task)),
//             const SizedBox(height: 24),
//           ],
//           if (completedTasks.isNotEmpty) ...[
//             _buildSectionHeader("Completed Tasks", Colors.green),
//             ...completedTasks.map((task) => _buildTaskCard(task)),
//             const SizedBox(height: 20),
//           ],
//           if (assignedTasks.isEmpty && completedTasks.isEmpty)
//              const Center(child: Text("No assigned or completed tasks.")),
//         ],
//       ),
//     );
//   }

//   Widget _buildSectionHeader(String title, Color color) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12.0, left: 4),
//       child: Row(
//         children: [
//           Container(width: 4, height: 18, color: color),
//           const SizedBox(width: 8),
//           Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         ],
//       ),
//     );
//   }

//   // --- HELPER: Decode Base64 Image safely ---
//   ImageProvider? _getProfileImage(String? base64String) {
//     if (base64String == null || base64String.isEmpty) return null;

//     try {
//       // 1. Remove the data URI scheme header if present (e.g. "data:image/png;base64,")
//       String cleanString = base64String;
//       if (base64String.contains(',')) {
//         cleanString = base64String.split(',').last;
//       }

//       // 2. Decode to bytes
//       Uint8List bytes = base64Decode(cleanString);
      

import 'dart:convert'; // Required for base64Decode & jsonEncode
import 'dart:typed_data'; // Required for Uint8List
// import 'package:eco_snap/core/app_theme.dart'; // Uncomment if you have this file
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../../providers/profile_provider.dart'; 

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key});

  @override
  State<CompletedTaskScreen> createState() => _CompletedTaskScreenState();
}

class _CompletedTaskScreenState extends State<CompletedTaskScreen> {
  // Local state variables
  List<dynamic> _allTasks = [];
  bool _isLoading = true;
  String _errorMessage = '';
  
  // Store the current employee ID
  String? _currentEmployeeId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initFetch();
    });
  }

  Future<void> _initFetch() async {
    try {
      final profileProv = Provider.of<ProfileProvider>(context, listen: false);
      _currentEmployeeId = profileProv.user?.id;
    } catch (e) {
      print("Provider not found: $e");
    }

    // FALLBACK ID (From your URL)
    if (_currentEmployeeId == null) {
      _currentEmployeeId = "69a005b68b430cce48459461"; 
    }

    if (_currentEmployeeId != null) {
      fetchTasks(_currentEmployeeId!);
    } else {
      setState(() {
        _errorMessage = "Employee ID is missing.";
        _isLoading = false;
      });
    }
  }

  Future<void> fetchTasks(String employeeId) async {
    final url = Uri.parse('https://eco-snap-delta.vercel.app/api/tasks/employee/$employeeId');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List) {
          setState(() {
            _allTasks = data;
            _isLoading = false;
          });
        } else {
          setState(() {
            _errorMessage = "Unexpected API format";
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _errorMessage = "Failed to load tasks (${response.statusCode})";
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = "Connection Error: $e";
        _isLoading = false;
      });
    }
  }

  // --- NEW: Submit Complaint API ---
  Future<void> submitComplaint(String userId, String wasteRequestId, String description) async {
    if (_currentEmployeeId == null) return;

    final url = Uri.parse('https://eco-snap-delta.vercel.app/api/complaints/employee');
    
    // Construct the body exactly as requested
    final Map<String, dynamic> body = {
      "userId": userId,
      "employeeId": _currentEmployeeId,
      "wasteRequestId": wasteRequestId,
      "description": description
    };

    try {
      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (c) => const Center(child: CircularProgressIndicator()),
      );

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      // Close loading indicator
      Navigator.of(context).pop(); 

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Complaint submitted successfully!")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed: ${response.body}")),
        );
      }
    } catch (e) {
      Navigator.of(context).pop(); // Close loading if error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error submitting: $e")),
      );
    }
  }

  // --- NEW: Show Dialog ---
  void _showComplaintDialog(String userId, String wasteRequestId) {
    final TextEditingController _descController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Report Issue"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Describe why you are filing a complaint (e.g., Mixed Waste):"),
              const SizedBox(height: 10),
              TextField(
                controller: _descController,
                maxLines: 3,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter description...",
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 161, 31, 21)),
              onPressed: () {
                if (_descController.text.isNotEmpty) {
                  Navigator.of(ctx).pop(); // Close dialog
                  submitComplaint(userId, wasteRequestId, _descController.text);
                }
              },
              child: const Text("Submit", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Worker Tasks"),
        elevation: 0,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_errorMessage.isNotEmpty) return Center(child: Text(_errorMessage, style: const TextStyle(color: Colors.red)));
    if (_allTasks.isEmpty) return const Center(child: Text("No tasks found."));

    final assignedTasks = _allTasks.where((t) => t['status'] == 'assigned').toList();
    final completedTasks = _allTasks.where((t) => t['status'] == 'completed').toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (assignedTasks.isNotEmpty) ...[
            _buildSectionHeader("Assigned Tasks", Colors.orange),
            ...assignedTasks.map((task) => _buildTaskCard(task)),
            const SizedBox(height: 24),
          ],
          if (completedTasks.isNotEmpty) ...[
            _buildSectionHeader("Completed Tasks", Colors.green),
            ...completedTasks.map((task) => _buildTaskCard(task)),
            const SizedBox(height: 20),
          ],
          if (assignedTasks.isEmpty && completedTasks.isEmpty)
             const Center(child: Text("No assigned or completed tasks.")),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4),
      child: Row(
        children: [
          Container(width: 4, height: 18, color: color),
          const SizedBox(width: 8),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // --- HELPER: Decode Base64 Image safely ---
  ImageProvider? _getProfileImage(String? base64String) {
    if (base64String == null || base64String.isEmpty) return null;

    try {
      String cleanString = base64String;
      if (base64String.contains(',')) {
        cleanString = base64String.split(',').last;
      }
      Uint8List bytes = base64Decode(cleanString);
      return MemoryImage(bytes);
    } catch (e) {
      print("⚠️ Error decoding base64 image: $e");
      return null;
    }
  }

  Widget _buildTaskCard(dynamic task) {
    final bool isDonation = task['donationId'] != null;
    final bool isWaste = task['requestId'] != null;
    final coreData = isDonation ? task['donationId'] : (isWaste ? task['requestId'] : null);

    if (coreData == null || coreData is! Map) return const SizedBox.shrink();

    // --- USER DETAILS ---
    final userObject = coreData['userId'];
    final String userName = (userObject != null && userObject['name'] != null) ? userObject['name'] : 'Unknown User';
    final String userAddress = (userObject != null && userObject['address'] != null) ? userObject['address'] : 'No Address';
    final String userPhone = (userObject != null && userObject['phone'] != null) ? userObject['phone'].toString() : 'No Phone';
    
    // --- ID EXTRACTION FOR COMPLAINT ---
    // Extract userId (The string ID inside the object)
    final String? targetUserId = (userObject != null) ? userObject['_id'] : null;
    // Extract wasteRequestId (The ID of the coreData object itself for waste)
    final String? wasteRequestId = isWaste ? coreData['_id'] : null;

    // --- IMAGE HANDLING ---
    final String? profileImageString = (userObject != null) ? userObject['profileImage'] : null;
    final ImageProvider? profileImageProvider = _getProfileImage(profileImageString);

    // --- TASK DETAILS ---
    String title = "";
    String dateStr = "";
    IconData iconData = Icons.help;
    Color iconColor = Colors.grey;

    if (isDonation) {
      title = "Donation: ${coreData['itemType'] ?? 'Items'}";
      iconData = Icons.volunteer_activism;
      iconColor = Colors.purple;
      dateStr = coreData['collectionDate'] ?? task['assignedAt'] ?? '';
    } else {
      String type = coreData['classification']?.toString().toUpperCase() ?? 'WASTE';
      title = "Waste Collection: $type";
      iconData = Icons.delete_outline;
      iconColor = Colors.green;
      dateStr = coreData['scheduledDate'] ?? task['assignedAt'] ?? '';
    }

    if (dateStr.length >= 10) dateStr = dateStr.substring(0, 10);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                  child: Icon(iconData, color: iconColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text("Date: $dateStr", style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              visualDensity: VisualDensity.compact,
              leading: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.blueGrey.shade100,
                backgroundImage: profileImageProvider, 
                child: profileImageProvider == null 
                    ? const Icon(Icons.person, size: 20, color: Colors.blueGrey) 
                    : null,
              ),
              title: Text(userName, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(userAddress, maxLines: 2, overflow: TextOverflow.ellipsis),
                  if (userPhone != 'No Phone')
                    Text(userPhone, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                ],
              ),
              // --- COMPLAINT BUTTON ---
              // Only show if it's a Waste task (API requires wasteRequestId) and we have IDs
              trailing: (isWaste && targetUserId != null && wasteRequestId != null) 
              ? InkWell(
                  onTap: () {
                    _showComplaintDialog(targetUserId, wasteRequestId);
                  },
                  child: Container(
                    height: 35,
                    width: 90,
                    decoration: BoxDecoration(
                      // Using Colors.redAccent for Complaint (Warning)
                      // If you want Green as per your previous code, use Colors.green
                      color: const Color.fromARGB(255, 189, 49, 49), 
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: const Center(
                      child: Text(
                        'Complaint', 
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)
                      )
                    ),
                  ),
                )
              : null, 
            ),
          ],
        ),
      ),
    );
  }
}