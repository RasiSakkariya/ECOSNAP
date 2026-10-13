// // // // import 'package:flutter/material.dart';
// // // // import 'package:provider/provider.dart';
// // // // import 'package:mobile_scanner/mobile_scanner.dart';
// // // // import '../../providers/task_provider.dart';
// // // // import '../../providers/profile_provider.dart';
// // // // import 'scanned_user_detail_screen.dart';

// // // // class TaskDetailScreen extends StatelessWidget {
// // // //   final Map<String, dynamic> task;
// // // //   const TaskDetailScreen({super.key, required this.task});

// // // //   void _scanQrCode(BuildContext context) {
// // // //     Navigator.of(context).push(
// // // //       MaterialPageRoute(
// // // //         builder: (context) => Scaffold(
// // // //           appBar: AppBar(title: const Text('Scan QR Code')),
// // // //           body: MobileScanner(
// // // //             onDetect: (capture) {
// // // //               final List<Barcode> barcodes = capture.barcodes;
// // // //               for (final barcode in barcodes) {
// // // //                 if (barcode.rawValue != null) {
// // // //                   Navigator.pop(context, barcode.rawValue);
// // // //                 }
// // // //               }
// // // //             },
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     ).then((userId) async {
// // // //       if (userId != null && userId is String) {
// // // //          // Show loading
// // // //          ScaffoldMessenger.of(context).showSnackBar(
// // // //            const SnackBar(content: Text('Fetching User Details...')),
// // // //          );
         
// // // //          final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
// // // //          await profileProvider.fetchUserDetails(userId);
         
// // // //          if (context.mounted) {
// // // //            ScaffoldMessenger.of(context).hideCurrentSnackBar();
// // // //            if (profileProvider.scannedUser != null) {
// // // //              Navigator.push(
// // // //                context,
// // // //                MaterialPageRoute(
// // // //                  builder: (context) => ScannedUserDetailScreen(user: profileProvider.scannedUser!),
// // // //                ),
// // // //              );
// // // //            } else {
// // // //              ScaffoldMessenger.of(context).showSnackBar(
// // // //                const SnackBar(content: Text('User not found or error fetching details.'), backgroundColor: Colors.red),
// // // //              );
// // // //            }
// // // //          }
// // // //       }
// // // //     });
// // // //   }

// // // //   void _completeTask(BuildContext context) async {
// // // //     final success = await Provider.of<TaskProvider>(context, listen: false)
// // // //         .updateTaskStatus(task['_id'], 'completed');
    
// // // //     if (success) {
// // // //       if (!context.mounted) return;
// // // //       ScaffoldMessenger.of(context).showSnackBar(
// // // //         const SnackBar(content: Text('Task marked as completed!')),
// // // //       );
// // // //       Navigator.pop(context);
// // // //     } else {
// // // //       if (!context.mounted) return;
// // // //       ScaffoldMessenger.of(context).showSnackBar(
// // // //         const SnackBar(content: Text('Failed to update task.'), backgroundColor: Colors.red),
// // // //       );
// // // //     }
// // // //   }

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       appBar: AppBar(
// // // //         title: const Text('Task Details'),
// // // //       ),
// // // //       body: Padding(
// // // //         padding: const EdgeInsets.all(24.0),
// // // //         child: Column(
// // // //           crossAxisAlignment: CrossAxisAlignment.stretch,
// // // //           children: [
// // // //             Text('Request ID: ${task['_id']}', style: const TextStyle(fontWeight: FontWeight.bold)),
// // // //             const SizedBox(height: 16),
// // // //             const Text('Location:', style: TextStyle(fontWeight: FontWeight.bold)),
// // // //             Text(task['address'] ?? 'No Address provided'),
// // // //              const SizedBox(height: 16),
// // // //              // Assuming task has status
// // // //             Text('Status: ${task['status']?.toUpperCase() ?? "PENDING"}'),
            
// // // //             const Spacer(),
            
// // // //             OutlinedButton.icon(
// // // //               onPressed: () => _scanQrCode(context),
// // // //               icon: const Icon(Icons.qr_code_scanner),
// // // //               label: const Text('Scan User QR Code'),
// // // //             ),
            
// // // //             const SizedBox(height: 16),
            
// // // //             ElevatedButton(
// // // //               onPressed: () => _completeTask(context),
// // // //               child: const Text('Mark as Completed'),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // // import 'package:flutter/material.dart';
// // // import 'package:provider/provider.dart';
// // // import 'package:mobile_scanner/mobile_scanner.dart';
// // // import '../../providers/task_provider.dart';
// // // import '../../providers/profile_provider.dart';
// // // import 'scanned_user_detail_screen.dart';

// // // class TaskDetailScreen extends StatelessWidget {
// // //   final Map<String, dynamic> task;
// // //   const TaskDetailScreen({super.key, required this.task});

// // //   // Helper to safely extract address from nested JSON
// // //   String _getAddress() {
// // //     try {
// // //       if (task['requestId'] != null && 
// // //           task['requestId']['userId'] != null && 
// // //           task['requestId']['userId']['address'] != null) {
// // //         return task['requestId']['userId']['address'];
// // //       }
// // //     } catch (e) {
// // //       return 'Address parsing error';
// // //     }
// // //     return 'No Address Provided';
// // //   }

// // //   // Helper to extract Customer Name
// // //   String _getCustomerName() {
// // //     try {
// // //       return task['requestId']['userId']['name'] ?? 'Unknown Customer';
// // //     } catch (e) {
// // //       return 'Unknown Customer';
// // //     }
// // //   }

// // //   // Helper to extract Phone
// // //   String _getCustomerPhone() {
// // //     try {
// // //       return task['requestId']['userId']['phone'] ?? 'No Phone';
// // //     } catch (e) {
// // //       return 'No Phone';
// // //     }
// // //   }

// // //   void _scanQrCode(BuildContext context) {
// // //     Navigator.of(context).push(
// // //       MaterialPageRoute(
// // //         builder: (context) => Scaffold(
// // //           appBar: AppBar(title: const Text('Scan QR Code')),
// // //           body: MobileScanner(
// // //             onDetect: (capture) {
// // //               final List<Barcode> barcodes = capture.barcodes;
// // //               for (final barcode in barcodes) {
// // //                 if (barcode.rawValue != null) {
// // //                   Navigator.pop(context, barcode.rawValue);
// // //                 }
// // //               }
// // //             },
// // //           ),
// // //         ),
// // //       ),
// // //     ).then((userId) async {
// // //       if (userId != null && userId is String) {
// // //          ScaffoldMessenger.of(context).showSnackBar(
// // //            const SnackBar(content: Text('Fetching User Details...')),
// // //          );
         
// // //          final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
// // //          await profileProvider.fetchUserDetails(userId);
         
// // //          if (context.mounted) {
// // //            ScaffoldMessenger.of(context).hideCurrentSnackBar();
// // //            if (profileProvider.scannedUser != null) {
// // //              Navigator.push(
// // //                context,
// // //                MaterialPageRoute(
// // //                  builder: (context) => ScannedUserDetailScreen(user: profileProvider.scannedUser!),
// // //                ),
// // //              );
// // //            } else {
// // //              ScaffoldMessenger.of(context).showSnackBar(
// // //                const SnackBar(content: Text('User not found or error fetching details.'), backgroundColor: Colors.red),
// // //              );
// // //            }
// // //          }
// // //       }
// // //     });
// // //   }

// // //   void _completeTask(BuildContext context) async {
// // //     final success = await Provider.of<TaskProvider>(context, listen: false)
// // //         .updateTaskStatus(task['_id'], 'completed');
    
// // //     if (success) {
// // //       if (!context.mounted) return;
// // //       ScaffoldMessenger.of(context).showSnackBar(
// // //         const SnackBar(content: Text('Task marked as completed!')),
// // //       );
// // //       Navigator.pop(context);
// // //     } else {
// // //       if (!context.mounted) return;
// // //       ScaffoldMessenger.of(context).showSnackBar(
// // //         const SnackBar(content: Text('Failed to update task.'), backgroundColor: Colors.red),
// // //       );
// // //     }
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final String address = _getAddress();
// // //     final String customerName = _getCustomerName();
// // //     final String customerPhone = _getCustomerPhone();
// // //     // Extract Waste Type (Classification)
// // //     final String wasteType = task['requestId']?['classification'] ?? 'General Waste';
// // //     // Format ID
// // //     final String taskId = task['_id'].toString().toUpperCase();
// // //     final String shortId = taskId.length > 6 ? taskId.substring(taskId.length - 6) : taskId;

// // //     return Scaffold(
// // //       backgroundColor: Colors.grey.shade100,
// // //       appBar: AppBar(
// // //         title: const Text('Task Details'),
// // //         elevation: 0,
// // //         backgroundColor: Colors.white,
// // //         foregroundColor: Colors.black,
// // //       ),
// // //       body: SingleChildScrollView(
// // //         padding: const EdgeInsets.all(24.0),
// // //         child: Column(
// // //           crossAxisAlignment: CrossAxisAlignment.stretch,
// // //           children: [
// // //             // 1. Header Card (ID and Status)
// // //             Container(
// // //               padding: const EdgeInsets.all(20),
// // //               decoration: BoxDecoration(
// // //                 color: Colors.white,
// // //                 borderRadius: BorderRadius.circular(16),
// // //                 boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
// // //               ),
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 children: [
// // //                   Row(
// // //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // //                     children: [
// // //                       Text('TASK #$shortId', style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.bold)),
// // //                       Container(
// // //                         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
// // //                         decoration: BoxDecoration(
// // //                           color: Colors.blue.shade50,
// // //                           borderRadius: BorderRadius.circular(8),
// // //                         ),
// // //                         child: Text(
// // //                           task['status']?.toUpperCase() ?? "PENDING",
// // //                           style: TextStyle(color: Colors.blue.shade700, fontWeight: FontWeight.bold, fontSize: 12),
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),
// // //                   const SizedBox(height: 10),
// // //                   Text(
// // //                     wasteType.toUpperCase(), 
// // //                     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),

// // //             const SizedBox(height: 20),

// // //             // 2. Customer & Address Details
// // //             Container(
// // //               padding: const EdgeInsets.all(20),
// // //               decoration: BoxDecoration(
// // //                 color: Colors.white,
// // //                 borderRadius: BorderRadius.circular(16),
// // //                 boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
// // //               ),
// // //               child: Column(
// // //                 crossAxisAlignment: CrossAxisAlignment.start,
// // //                 children: [
// // //                   _buildDetailRow(Icons.person, "Customer", customerName),
// // //                   const Divider(height: 30),
// // //                   _buildDetailRow(Icons.phone, "Phone", customerPhone),
// // //                   const Divider(height: 30),
// // //                   // ADDED ADDRESS HERE
// // //                   _buildDetailRow(Icons.location_on, "Pickup Address", address),
// // //                 ],
// // //               ),
// // //             ),
            
// // //             const SizedBox(height: 40),
            
// // //             // 3. Actions
// // //             OutlinedButton.icon(
// // //               onPressed: () => _scanQrCode(context),
// // //               icon: const Icon(Icons.qr_code_scanner),
// // //               label: const Text('Scan User QR Code'),
// // //               style: OutlinedButton.styleFrom(
// // //                 padding: const EdgeInsets.symmetric(vertical: 16),
// // //                 side: const BorderSide(color: Colors.blue),
// // //               ),
// // //             ),
            
// // //             const SizedBox(height: 16),
            
// // //             ElevatedButton(
// // //               onPressed: () => _completeTask(context),
// // //               style: ElevatedButton.styleFrom(
// // //                 backgroundColor: Colors.green,
// // //                 foregroundColor: Colors.white,
// // //                 padding: const EdgeInsets.symmetric(vertical: 16),
// // //                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// // //               ),
// // //               child: const Text('Mark as Completed', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   // Helper widget for clean rows
// // //   Widget _buildDetailRow(IconData icon, String label, String value) {
// // //     return Row(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //         Icon(icon, color: Colors.blue, size: 22),
// // //         const SizedBox(width: 12),
// // //         Expanded(
// // //           child: Column(
// // //             crossAxisAlignment: CrossAxisAlignment.start,
// // //             children: [
// // //               Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
// // //               const SizedBox(height: 4),
// // //               Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
// // //             ],
// // //           ),
// // //         ),
// // //       ],
// // //     );
// // //   }
// // // }
// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import 'package:mobile_scanner/mobile_scanner.dart';
// // import 'package:url_launcher/url_launcher.dart'; // Import this package
// // import '../../providers/task_provider.dart';
// // import '../../providers/profile_provider.dart';
// // import 'scanned_user_detail_screen.dart';

// // class TaskDetailScreen extends StatelessWidget {
// //   final Map<String, dynamic> task;
// //   const TaskDetailScreen({super.key, required this.task});

// //   // --- HELPER FUNCTIONS ---

// //   String _getAddress() {
// //     try {
// //       if (task['requestId'] != null && 
// //           task['requestId']['userId'] != null && 
// //           task['requestId']['userId']['address'] != null) {
// //         return task['requestId']['userId']['address'];
// //       }
// //     } catch (e) {
// //       return 'Address parsing error';
// //     }
// //     return 'No Address Provided';
// //   }

// //   String _getCustomerName() {
// //     try {
// //       return task['requestId']['userId']['name'] ?? 'Unknown Customer';
// //     } catch (e) {
// //       return 'Unknown Customer';
// //     }
// //   }

// //   String _getCustomerPhone() {
// //     try {
// //       return task['requestId']['userId']['phone'] ?? 'No Phone';
// //     } catch (e) {
// //       return 'No Phone';
// //     }
// //   }

// //   // --- NEW: FUNCTION TO OPEN GOOGLE MAPS ---
// //   Future<void> _openGoogleMaps(BuildContext context) async {
// //     try {
// //       // 1. Extract coordinates from the JSON structure
// //       // Structure based on your API: userId -> location -> coordinates
// //       final userLocation = task['requestId']?['userId']?['location'];
      
// //       if (userLocation != null && userLocation['coordinates'] != null) {
// //         final List coordinates = userLocation['coordinates'];
        
// //         // MongoDB GeoJSON format is usually [Longitude, Latitude]
// //         // Google Maps needs [Latitude, Longitude]
// //         final double lng = coordinates[0]; // Longitude
// //         final double lat = coordinates[1]; // Latitude

// //         // Check if coordinates are valid (not 0,0 which often means not set)
// //         if (lat == 0 && lng == 0) {
// //           throw Exception("Invalid coordinates (0,0)");
// //         }

// //         // 2. Create the Google Maps URL
// //         final Uri googleMapsUrl = Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$lng");

// //         // 3. Launch the URL
// //         if (await canLaunchUrl(googleMapsUrl)) {
// //           await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
// //         } else {
// //           if (context.mounted) {
// //             ScaffoldMessenger.of(context).showSnackBar(
// //               const SnackBar(content: Text('Could not open Maps application.')),
// //             );
// //           }
// //         }
// //       } else {
// //         throw Exception("Location data missing");
// //       }
// //     } catch (e) {
// //       if (context.mounted) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(
// //             content: Text('Location coordinates not available for this user.'),
// //             backgroundColor: Colors.red,
// //           ),
// //         );
// //       }
// //     }
// //   }

// //   // --- ACTION FUNCTIONS ---

// //   void _scanQrCode(BuildContext context) {
// //     Navigator.of(context).push(
// //       MaterialPageRoute(
// //         builder: (context) => Scaffold(
// //           appBar: AppBar(title: const Text('Scan QR Code')),
// //           body: MobileScanner(
// //             onDetect: (capture) {
// //               final List<Barcode> barcodes = capture.barcodes;
// //               for (final barcode in barcodes) {
// //                 if (barcode.rawValue != null) {
// //                   Navigator.pop(context, barcode.rawValue);
// //                 }
// //               }
// //             },
// //           ),
// //         ),
// //       ),
// //     ).then((userId) async {
// //       if (userId != null && userId is String) {
// //          ScaffoldMessenger.of(context).showSnackBar(
// //            const SnackBar(content: Text('Fetching User Details...')),
// //          );
         
// //          final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
// //          await profileProvider.fetchUserDetails(userId);
         
// //          if (context.mounted) {
// //            ScaffoldMessenger.of(context).hideCurrentSnackBar();
// //            if (profileProvider.scannedUser != null) {
// //              Navigator.push(
// //                context,
// //                MaterialPageRoute(
// //                  builder: (context) => ScannedUserDetailScreen(user: profileProvider.scannedUser!),
// //                ),
// //              );
// //            } else {
// //              ScaffoldMessenger.of(context).showSnackBar(
// //                const SnackBar(content: Text('User not found or error fetching details.'), backgroundColor: Colors.red),
// //              );
// //            }
// //          }
// //       }
// //     });
// //   }

// //   void _completeTask(BuildContext context) async {
// //     final success = await Provider.of<TaskProvider>(context, listen: false)
// //         .updateTaskStatus(task['_id'], 'completed');
    
// //     if (success) {
// //       if (!context.mounted) return;
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text('Task marked as completed!')),
// //       );
// //       Navigator.pop(context);
// //     } else {
// //       if (!context.mounted) return;
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text('Failed to update task.'), backgroundColor: Colors.red),
// //       );
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final String address = _getAddress();
// //     final String customerName = _getCustomerName();
// //     final String customerPhone = _getCustomerPhone();
// //     final String wasteType = task['requestId']?['classification'] ?? 'General Waste';
// //     final String taskId = task['_id'].toString().toUpperCase();
// //     final String shortId = taskId.length > 6 ? taskId.substring(taskId.length - 6) : taskId;

// //     return Scaffold(
// //       backgroundColor: Colors.grey.shade100,
// //       appBar: AppBar(
// //         title: const Text('Task Details'),
// //         elevation: 0,
// //         backgroundColor: Colors.white,
// //         foregroundColor: Colors.black,
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(24.0),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.stretch,
// //           children: [
// //             // 1. Header Card
// //             Container(
// //               padding: const EdgeInsets.all(20),
// //               decoration: BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.circular(16),
// //                 boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
// //               ),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       Text('TASK #$shortId', style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.bold)),
// //                       Container(
// //                         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
// //                         decoration: BoxDecoration(
// //                           color: Colors.blue.shade50,
// //                           borderRadius: BorderRadius.circular(8),
// //                         ),
// //                         child: Text(
// //                           task['status']?.toUpperCase() ?? "PENDING",
// //                           style: TextStyle(color: Colors.blue.shade700, fontWeight: FontWeight.bold, fontSize: 12),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   const SizedBox(height: 10),
// //                   Text(
// //                     wasteType.toUpperCase(), 
// //                     style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(height: 20),

// //             // 2. Customer & Address Details
// //             Container(
// //               padding: const EdgeInsets.all(20),
// //               decoration: BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.circular(16),
// //                 boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
// //               ),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   _buildDetailRow(Icons.person, "Customer", customerName),
// //                   const Divider(height: 30),
// //                   _buildDetailRow(Icons.phone, "Phone", customerPhone),
// //                   const Divider(height: 30),
// //                   _buildDetailRow(Icons.location_on, "Pickup Address", address),
                  
// //                   const SizedBox(height: 16),
                  
// //                   // --- NEW GOOGLE MAP BUTTON ---
// //                   SizedBox(
// //                     width: double.infinity,
// //                     child: ElevatedButton.icon(
// //                       onPressed: () => _openGoogleMaps(context),
// //                       icon: const Icon(Icons.map, color: Colors.white),
// //                       label: const Text('Open Google Maps', style: TextStyle(fontWeight: FontWeight.bold)),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.blueAccent, // Distinct color
// //                         foregroundColor: Colors.white,
// //                         padding: const EdgeInsets.symmetric(vertical: 12),
// //                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
            
// //             const SizedBox(height: 40),
            
// //             // 3. Bottom Actions
// //             OutlinedButton.icon(
// //               onPressed: () => _scanQrCode(context),
// //               icon: const Icon(Icons.qr_code_scanner),
// //               label: const Text('Scan User QR Code'),
// //               style: OutlinedButton.styleFrom(
// //                 padding: const EdgeInsets.symmetric(vertical: 16),
// //                 side: const BorderSide(color: Colors.blue),
// //               ),
// //             ),
            
// //             const SizedBox(height: 16),
            
// //             ElevatedButton(
// //               onPressed: () => _completeTask(context),
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: Colors.green,
// //                 foregroundColor: Colors.white,
// //                 padding: const EdgeInsets.symmetric(vertical: 16),
// //                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //               ),
// //               child: const Text('Mark as Completed', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildDetailRow(IconData icon, String label, String value) {
// //     return Row(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Icon(icon, color: Colors.blue, size: 22),
// //         const SizedBox(width: 12),
// //         Expanded(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
// //               const SizedBox(height: 4),
// //               Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }
// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import 'package:mobile_scanner/mobile_scanner.dart';
// // import 'package:url_launcher/url_launcher.dart'; // REQUIRED IMPORT
// // import '../../providers/task_provider.dart';
// // import '../../providers/profile_provider.dart';
// // import 'scanned_user_detail_screen.dart';

// // class TaskDetailScreen extends StatelessWidget {
// //   final Map<String, dynamic> task;
// //   const TaskDetailScreen({super.key, required this.task});

// //   // --- 1. Address Helper ---
// //   String _getAddress() {
// //     try {
// //       if (task['requestId'] != null && 
// //           task['requestId']['userId'] != null && 
// //           task['requestId']['userId']['address'] != null) {
// //         return task['requestId']['userId']['address'];
// //       }
// //     } catch (e) {
// //       return 'Address parsing error';
// //     }
// //     return 'No Address Provided';
// //   }

// //   // --- 2. Google Maps Function ---
// //  Future<void> _openGoogleMaps(BuildContext context) async {
// //   try {
// //     final userLocation = task['requestId']?['userId']?['location'];
    
// //     if (userLocation != null && userLocation['coordinates'] != null) {
// //       final List coordinates = userLocation['coordinates'];
      
// //       // Mongo GeoJSON is [Longitude, Latitude]
// //       final double lng = (coordinates[0] as num).toDouble(); 
// //       final double lat = (coordinates[1] as num).toDouble();

// //       // Use the 'geo:' scheme for the native Maps app, or 'https' for the browser
// //       // This URL format is most reliable for Google Maps
// //       final String googleMapsUrl = "https://www.google.com/maps/search/?api=1&query=$lat,$lng";
// //       final Uri uri = Uri.parse(googleMapsUrl);

// //       // Check if the URL can be launched
// //       if (await canLaunchUrl(uri)) {
// //         await launchUrl(
// //           uri, 
// //           mode: LaunchMode.externalApplication, // Opens in Google Maps App or Browser
// //         );
// //       } else {
// //         throw 'Could not launch Maps URL';
// //       }
// //     } else {
// //       if (context.mounted) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text('Location coordinates missing.')),
// //         );
// //       }
// //     }
// //   } catch (e) {
// //     debugPrint("Map Error: $e");
// //     if (context.mounted) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text('Error: $e'), 
// //           backgroundColor: Colors.red
// //         ),
// //       );
// //     }
// //   }
// // }
// //   // --- Helpers for Name/Phone ---
// //   String _getCustomerName() {
// //     try {
// //       return task['requestId']['userId']['name'] ?? 'Unknown Customer';
// //     } catch (e) {
// //       return 'Unknown Customer';
// //     }
// //   }

// //   String _getCustomerPhone() {
// //     try {
// //       return task['requestId']['userId']['phone'] ?? 'No Phone';
// //     } catch (e) {
// //       return 'No Phone';
// //     }
// //   }

// //   // --- QR Scan Logic ---
// //   void _scanQrCode(BuildContext context) {
// //     Navigator.of(context).push(
// //       MaterialPageRoute(
// //         builder: (context) => Scaffold(
// //           appBar: AppBar(title: const Text('Scan QR Code')),
// //           body: MobileScanner(
// //             onDetect: (capture) {
// //               final List<Barcode> barcodes = capture.barcodes;
// //               for (final barcode in barcodes) {
// //                 if (barcode.rawValue != null) {
// //                   Navigator.pop(context, barcode.rawValue);
// //                 }
// //               }
// //             },
// //           ),
// //         ),
// //       ),
// //     ).then((userId) async {
// //       if (userId != null && userId is String) {
// //          ScaffoldMessenger.of(context).showSnackBar(
// //            const SnackBar(content: Text('Fetching User Details...')),
// //          );
         
// //          final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
// //          await profileProvider.fetchUserDetails(userId);
         
// //          if (context.mounted) {
// //            ScaffoldMessenger.of(context).hideCurrentSnackBar();
// //            if (profileProvider.scannedUser != null) {
// //              Navigator.push(
// //                context,
// //                MaterialPageRoute(
// //                  builder: (context) => ScannedUserDetailScreen(user: profileProvider.scannedUser!),
// //                ),
// //              );
// //            } else {
// //              ScaffoldMessenger.of(context).showSnackBar(
// //                const SnackBar(content: Text('User not found.'), backgroundColor: Colors.red),
// //              );
// //            }
// //          }
// //       }
// //     });
// //   }

// //   void _completeTask(BuildContext context) async {
// //     final success = await Provider.of<TaskProvider>(context, listen: false)
// //         .updateTaskStatus(task['_id'], 'completed');
    
// //     if (success && context.mounted) {
// //       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Task completed!')));
// //       Navigator.pop(context);
// //     } else if (context.mounted) {
// //       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to update task.'), backgroundColor: Colors.red));
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final String address = _getAddress();
// //     final String customerName = _getCustomerName();
// //     final String customerPhone = _getCustomerPhone();
// //     final String wasteType = task['requestId']?['classification'] ?? 'General Waste';
// //     final String taskId = task['_id'].toString().toUpperCase();
// //     final String shortId = taskId.length > 6 ? taskId.substring(taskId.length - 6) : taskId;

// //     return Scaffold(
// //       backgroundColor: Colors.grey.shade100,
// //       appBar: AppBar(
// //         title: const Text('Task Details'),
// //         elevation: 0,
// //         backgroundColor: Colors.white,
// //         foregroundColor: Colors.black,
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(24.0),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.stretch,
// //           children: [
// //             // --- HEADER ---
// //             Container(
// //               padding: const EdgeInsets.all(20),
// //               decoration: BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.circular(16),
// //                 boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
// //               ),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Row(
// //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                     children: [
// //                       Text('TASK #$shortId', style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.bold)),
// //                       Container(
// //                         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
// //                         decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8)),
// //                         child: Text(task['status']?.toUpperCase() ?? "PENDING", style: TextStyle(color: Colors.blue.shade700, fontWeight: FontWeight.bold, fontSize: 12)),
// //                       ),
// //                     ],
// //                   ),
// //                   const SizedBox(height: 10),
// //                   Text(wasteType.toUpperCase(), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(height: 20),

// //             // --- CUSTOMER DETAILS & MAP BUTTON ---
// //             Container(
// //               padding: const EdgeInsets.all(20),
// //               decoration: BoxDecoration(
// //                 color: Colors.white,
// //                 borderRadius: BorderRadius.circular(16),
// //                 boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
// //               ),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   _buildDetailRow(Icons.person, "Customer", customerName),
// //                   const Divider(height: 30),
// //                   _buildDetailRow(Icons.phone, "Phone", customerPhone),
// //                   const Divider(height: 30),
// //                   _buildDetailRow(Icons.location_on, "Pickup Address", address),
                  
// //                   const SizedBox(height: 20),
                  
// //                   // --- GOOGLE MAPS BUTTON ---
// //                   SizedBox(
// //                     width: double.infinity,
// //                     child: ElevatedButton.icon(
// //                       onPressed: () => _openGoogleMaps(context),
// //                       icon: const Icon(Icons.map, color: Colors.white),
// //                       label: const Text('Open in Google Maps', style: TextStyle(fontWeight: FontWeight.bold)),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.blue, 
// //                         foregroundColor: Colors.white,
// //                         padding: const EdgeInsets.symmetric(vertical: 12),
// //                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
// //                         elevation: 0,
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
            
// //             const SizedBox(height: 40),
            
// //             // --- FOOTER ACTIONS ---
// //             OutlinedButton.icon(
// //               onPressed: () => _scanQrCode(context),
// //               icon: const Icon(Icons.qr_code_scanner),
// //               label: const Text('Scan User QR Code'),
// //               style: OutlinedButton.styleFrom(
// //                 padding: const EdgeInsets.symmetric(vertical: 16),
// //                 side: const BorderSide(color: Colors.blue),
// //               ),
// //             ),
            
// //             const SizedBox(height: 16),
            
// //             ElevatedButton(
// //               onPressed: () => _completeTask(context),
// //               style: ElevatedButton.styleFrom(
// //                 backgroundColor: Colors.green,
// //                 foregroundColor: Colors.white,
// //                 padding: const EdgeInsets.symmetric(vertical: 16),
// //                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //               ),
// //               child: const Text('Mark as Completed', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildDetailRow(IconData icon, String label, String value) {
// //     return Row(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Icon(icon, color: Colors.blue, size: 22),
// //         const SizedBox(width: 12),
// //         Expanded(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
// //               const SizedBox(height: 4),
// //               Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }
// // import 'dart:convert';
// // import 'dart:typed_data';
// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import 'package:mobile_scanner/mobile_scanner.dart';
// // import 'package:url_launcher/url_launcher.dart';
// // import '../../providers/task_provider.dart';
// // import '../../providers/profile_provider.dart';
// // import 'scanned_user_detail_screen.dart';

// // class TaskDetailScreen extends StatelessWidget {
// //   final Map<String, dynamic> task;
// //   const TaskDetailScreen({super.key, required this.task});

// //   // --- 1. Base64 Image Decoder ---
// //   Widget _buildWasteImage(String? base64String) {
// //     if (base64String == null || base64String.isEmpty) {
// //       return Container(
// //         height: 200,
// //         decoration: BoxDecoration(
// //           color: Colors.grey.shade200,
// //           borderRadius: BorderRadius.circular(16),
// //         ),
// //         child: const Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             Icon(Icons.image_not_supported_outlined, size: 50, color: Colors.grey),
// //             Text("No Waste Image Provided", style: TextStyle(color: Colors.grey)),
// //           ],
// //         ),
// //       );
// //     }

// //     try {
// //       String cleanBase64 = base64String.contains(',') ? base64String.split(',').last : base64String;
// //       Uint8List bytes = base64Decode(cleanBase64.trim());

// //       return ClipRRect(
// //         borderRadius: BorderRadius.circular(16),
// //         child: Image.memory(
// //           bytes,
// //           height: 220,
// //           width: double.infinity,
// //           fit: BoxFit.cover,
// //           errorBuilder: (context, error, stackTrace) => const Center(child: Text("Invalid Image Data")),
// //         ),
// //       );
// //     } catch (e) {
// //       return const Center(child: Text("Error loading image"));
// //     }
// //   }

// //   // --- 2. QR Scan & User ID Validation ---
// //   void _scanQrCode(BuildContext context) {
// //     final String expectedUserId = task['requestId']?['userId']?['_id'] ?? '';

// //     Navigator.of(context).push(
// //       MaterialPageRoute(
// //         builder: (context) => Scaffold(
// //           appBar: AppBar(title: const Text('Verify Citizen QR')),
// //           body: MobileScanner(
// //             onDetect: (capture) {
// //               final barcode = capture.barcodes.first;
// //               if (barcode.rawValue != null) {
// //                 Navigator.pop(context, barcode.rawValue);
// //               }
// //             },
// //           ),
// //         ),
// //       ),
// //     ).then((scannedValue) async {
// //       if (scannedValue == null) return;

// //       String scannedId = '';
// //       try {
// //         // Handle if QR is JSON string (from previous step) or plain ID
// //         if (scannedValue.startsWith('{')) {
// //           Map<String, dynamic> data = jsonDecode(scannedValue);
// //           scannedId = data['id'] ?? '';
// //         } else {
// //           scannedId = scannedValue;
// //         }

// //         // VALIDATION: Check if scanned user matches the task user
// //         if (scannedId != expectedUserId) {
// //           _showError(context, "Identity Mismatch! This QR does not belong to this customer.");
// //           return;
// //         }

// //         _showStatus(context, 'Fetching Verified Details...');
// //         final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
// //         await profileProvider.fetchUserDetails(scannedId);

// //         if (context.mounted) {
// //           if (profileProvider.scannedUser != null) {
// //             Navigator.push(
// //               context,
// //               MaterialPageRoute(
// //                 builder: (context) => ScannedUserDetailScreen(user: profileProvider.scannedUser!),
// //               ),
// //             );
// //           } else {
// //             _showError(context, 'User record not found in database.');
// //           }
// //         }
// //       } catch (e) {
// //         _showError(context, "Invalid QR Format");
// //       }
// //     });
// //   }

// //   // --- 3. UI Helpers ---
// //   void _showError(BuildContext context, String msg) {
// //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
// //   }

// //   void _showStatus(BuildContext context, String msg) {
// //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
// //   }

// //   Future<void> _openGoogleMaps(BuildContext context) async {
// //     final userLocation = task['requestId']?['userId']?['location'];
// //     if (userLocation != null && userLocation['coordinates'] != null) {
// //       final List coords = userLocation['coordinates'];
// //       final String url = "https://www.google.com/maps/search/?api=1&query=${coords[1]},${coords[0]}";
// //       final Uri uri = Uri.parse(url);
// //       if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final String wasteType = task['requestId']?['classification'] ?? 'General';
// //     final String wasteImageBase64 = task['requestId']?['wasteImage'] ?? '';
// //     final String customerName = task['requestId']?['userId']?['name'] ?? 'Unknown';
// //     final String address = task['requestId']?['userId']?['address'] ?? 'No Address';
// //     final String status = task['status'] ?? 'pending';

// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF8FAF8), // Very light green tint
// //       appBar: AppBar(
// //         title: const Text('Task Summary', style: TextStyle(fontWeight: FontWeight.bold)),
// //         centerTitle: true,
// //         backgroundColor: Colors.white,
// //         foregroundColor: Colors.black,
// //         elevation: 0.5,
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // STATUS BADGE
// //             _buildStatusHeader(status, task['_id'].toString()),

// //             const SizedBox(height: 20),

// //             // WASTE IMAGE SECTION
// //             const Text("Waste Image", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             const SizedBox(height: 10),
// //             _buildWasteImage(wasteImageBase64),

// //             const SizedBox(height: 25),

// //             // TASK INFO CARD
// //             Container(
// //               padding: const EdgeInsets.all(20),
// //               decoration: _cardStyle(),
// //               child: Column(
// //                 children: [
// //                   _infoTile(Icons.recycling, "Waste Category", wasteType, Colors.green),
// //                   const Divider(height: 30),
// //                   _infoTile(Icons.person_pin, "Citizen Name", customerName, Colors.blue),
// //                   const Divider(height: 30),
// //                   _infoTile(Icons.map_outlined, "Address", address, Colors.orange),
// //                   const SizedBox(height: 20),
                  
// //                   // GOOGLE MAPS BUTTON
// //                   SizedBox(
// //                     width: double.infinity,
// //                     height: 50,
// //                     child: ElevatedButton.icon(
// //                       onPressed: () => _openGoogleMaps(context),
// //                       icon: const Icon(Icons.directions),
// //                       label: const Text("Navigate to Pickup", style: TextStyle(fontWeight: FontWeight.bold)),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.blue.shade700,
// //                         foregroundColor: Colors.white,
// //                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             const SizedBox(height: 30),

// //             // ACTION BUTTONS
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: _actionButton(
// //                     onPressed: () => _scanQrCode(context),
// //                     icon: Icons.qr_code_scanner,
// //                     label: "Verify QR",
// //                     color: Colors.black,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 15),
// //                 Expanded(
// //                   child: _actionButton(
// //                     onPressed: () {
// //                       Provider.of<TaskProvider>(context, listen: false).updateTaskStatus(task['_id'], 'completed');
// //                       Navigator.pop(context);
// //                     },
// //                     icon: Icons.check_circle,
// //                     label: "Complete",
// //                     color: Colors.green.shade700,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 20),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // --- UI BUILDING BLOCKS ---

// //   Widget _buildStatusHeader(String status, String id) {
// //     bool isDone = status == 'completed';
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //       children: [
// //         Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text("TASK ID", style: TextStyle(color: Colors.grey.shade500, letterSpacing: 1.2, fontSize: 11)),
// //             Text("#${id.substring(id.length - 8).toUpperCase()}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
// //           ],
// //         ),
// //         Container(
// //           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
// //           decoration: BoxDecoration(
// //             color: isDone ? Colors.green.shade50 : Colors.orange.shade50,
// //             borderRadius: BorderRadius.circular(20),
// //             border: Border.all(color: isDone ? Colors.green : Colors.orange),
// //           ),
// //           child: Text(
// //             status.toUpperCase(),
// //             style: TextStyle(color: isDone ? Colors.green.shade700 : Colors.orange.shade700, fontWeight: FontWeight.bold, fontSize: 12),
// //           ),
// //         )
// //       ],
// //     );
// //   }

// //   BoxDecoration _cardStyle() {
// //     return BoxDecoration(
// //       color: Colors.white,
// //       borderRadius: BorderRadius.circular(20),
// //       boxShadow: [
// //         BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5)),
// //       ],
// //     );
// //   }

// //   Widget _infoTile(IconData icon, String label, String value, Color iconColor) {
// //     return Row(
// //       children: [
// //         Container(
// //           padding: const EdgeInsets.all(10),
// //           decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
// //           child: Icon(icon, color: iconColor, size: 20),
// //         ),
// //         const SizedBox(width: 15),
// //         Expanded(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
// //               Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _actionButton({required VoidCallback onPressed, required IconData icon, required String label, required Color color}) {
// //     return SizedBox(
// //       height: 60,
// //       child: ElevatedButton.icon(
// //         onPressed: onPressed,
// //         icon: Icon(icon, size: 20),
// //         label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor: color,
// //           foregroundColor: Colors.white,
// //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
// //           elevation: 0,
// //         ),
// //       ),
// //     );
// //   }
// // }
// // import 'dart:convert';
// // import 'dart:typed_data';
// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import 'package:mobile_scanner/mobile_scanner.dart';
// // import 'package:url_launcher/url_launcher.dart';
// // import '../../providers/task_provider.dart';
// // import '../../providers/profile_provider.dart';
// // import 'scanned_user_detail_screen.dart';

// // class TaskDetailScreen extends StatelessWidget {
// //   final Map<String, dynamic> task;
// //   const TaskDetailScreen({super.key, required this.task});

// //   // --- 1. Base64 Image Decoder ---
// //   Widget _buildWasteImage(String? base64String) {
// //     if (base64String == null || base64String.isEmpty) {
// //       return Container(
// //         height: 200,
// //         width: double.infinity,
// //         decoration: BoxDecoration(
// //           color: Colors.grey.shade200,
// //           borderRadius: BorderRadius.circular(16),
// //         ),
// //         child: const Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             Icon(Icons.image_not_supported_outlined, size: 50, color: Colors.grey),
// //             Text("No Waste Image Provided", style: TextStyle(color: Colors.grey)),
// //           ],
// //         ),
// //       );
// //     }

// //     try {
// //       String cleanBase64 = base64String.contains(',') ? base64String.split(',').last : base64String;
// //       Uint8List bytes = base64Decode(cleanBase64.trim());

// //       return ClipRRect(
// //         borderRadius: BorderRadius.circular(16),
// //         child: Image.memory(
// //           bytes,
// //           height: 220,
// //           width: double.infinity,
// //           fit: BoxFit.cover,
// //           errorBuilder: (context, error, stackTrace) => const Center(child: Text("Invalid Image Data")),
// //         ),
// //       );
// //     } catch (e) {
// //       return const Center(child: Text("Error loading image"));
// //     }
// //   }
// //   void _scanQrCode(BuildContext context) {
// //     // 1. Ensure we have the ID to compare against
// //     // Using .toString() to avoid type errors if the ID is not a String
// //     final String expectedUserId = task['requestId']?['userId']?['_id']?.toString() ?? '';

// //     if (expectedUserId.isEmpty) {
// //       _showError(context, "Error: Task data is missing User ID.");
// //       return;
// //     }

// //     Navigator.of(context).push(
// //       MaterialPageRoute(
// //         builder: (context) => QRScannerOverlay(
// //           onScan: (scannedValue) => Navigator.pop(context, scannedValue),
// //         ),
// //       ),
// //     ).then((scannedValue) async {
// //       if (scannedValue == null || scannedValue.isEmpty) return;

// //       String scannedId = '';
      
// //       try {
// //         // 2. EXTRACTION LOGIC: Handle 3 different potential QR formats
// //         if (scannedValue.startsWith('{')) {
// //           // Format A: JSON String
// //           Map<String, dynamic> data = jsonDecode(scannedValue);
// //           scannedId = (data['id'] ?? data['_id'] ?? '').toString();
// //         } 
// //         else if (scannedValue.contains('ID      :')) {
// //           // Format B: The "Identity Table" text format you shared
// //           // Extracts the ID from the line "ID      : 12345"
// //           final RegExp idRegex = RegExp(r"ID\s+:\s+([^\n]+)");
// //           final match = idRegex.firstMatch(scannedValue);
// //           if (match != null) {
// //             scannedId = match.group(1)!.trim();
// //           }
// //         } 
// //         else {
// //           // Format C: Raw ID string
// //           scannedId = scannedValue.trim();
// //         }

// //         // 3. VALIDATION: Check for match
// //         // Use lowercase comparison to avoid case-sensitive mismatches in hex IDs
// //         if (scannedId.toLowerCase() != expectedUserId.toLowerCase()) {
// //           print("Expected: $expectedUserId");
// //           print("Scanned: $scannedId");
// //           _showError(context, "Identity Mismatch! This QR belongs to another user.");
// //           return;
// //         }

// //         // 4. FETCH AND NAVIGATE
// //         _showLoading(context);
// //         final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
// //         await profileProvider.fetchUserDetails(scannedId);
        
// //         if (context.mounted) Navigator.pop(context); // Close loading

// //         if (context.mounted) {
// //           if (profileProvider.scannedUser != null) {
// //             Navigator.push(
// //               context,
// //               MaterialPageRoute(
// //                 builder: (context) => ScannedUserDetailScreen(user: profileProvider.scannedUser!),
// //               ),
// //             );
// //           } else {
// //             _showError(context, 'User not found in database.');
// //           }
// //         }
// //       } catch (e) {
// //         _showError(context, "Scanning Error: Invalid Data");
// //       }
// //     });
// //   }

 

// //   // --- 3. UI Helpers ---
// //   void _showError(BuildContext context, String msg) {
// //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
// //   }

// //   void _showStatus(BuildContext context, String msg) {
// //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
// //   }

// //   void _showLoading(BuildContext context) {
// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (context) => const Center(child: CircularProgressIndicator(color: Colors.green)),
// //     );
// //   }

// //   Future<void> _openGoogleMaps(BuildContext context) async {
// //     final userLocation = task['requestId']?['userId']?['location'];
// //     if (userLocation != null && userLocation['coordinates'] != null) {
// //       final List coords = userLocation['coordinates'];
// //       // MongoDB coordinates are [Long, Lat]
// //       final String url = "https://www.google.com/maps/search/?api=1&query=${coords[1]},${coords[0]}";
// //       final Uri uri = Uri.parse(url);
// //       if (await canLaunchUrl(uri)) {
// //         await launchUrl(uri, mode: LaunchMode.externalApplication);
// //       }
// //     } else {
// //       _showError(context, "Location coordinates not available.");
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final String wasteType = task['requestId']?['classification'] ?? 'General';
// //     final String wasteImageBase64 = task['requestId']?['wasteImage'] ?? '';
// //     final String customerName = task['requestId']?['userId']?['name'] ?? 'Unknown';
// //     final String address = task['requestId']?['userId']?['address'] ?? 'No Address';
// //     final String status = task['status'] ?? 'pending';

// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF8FAF8),
// //       appBar: AppBar(
// //         title: const Text('Task Summary', style: TextStyle(fontWeight: FontWeight.bold)),
// //         centerTitle: true,
// //         backgroundColor: Colors.white,
// //         foregroundColor: Colors.black,
// //         elevation: 0.5,
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             _buildStatusHeader(status, task['_id'].toString()),
// //             const SizedBox(height: 20),
// //             const Text("Waste Image", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //             const SizedBox(height: 10),
// //             _buildWasteImage(wasteImageBase64),
// //             const SizedBox(height: 25),
// //             Container(
// //               padding: const EdgeInsets.all(20),
// //               decoration: _cardStyle(),
// //               child: Column(
// //                 children: [
// //                   _infoTile(Icons.recycling, "Waste Category", wasteType, Colors.green),
// //                   const Divider(height: 30),
// //                   _infoTile(Icons.person_pin, "Citizen Name", customerName, Colors.blue),
// //                   const Divider(height: 30),
// //                   _infoTile(Icons.map_outlined, "Address", address, Colors.orange),
// //                   const SizedBox(height: 20),
// //                   SizedBox(
// //                     width: double.infinity,
// //                     height: 50,
// //                     child: ElevatedButton.icon(
// //                       onPressed: () => _openGoogleMaps(context),
// //                       icon: const Icon(Icons.directions),
// //                       label: const Text("Navigate to Pickup", style: TextStyle(fontWeight: FontWeight.bold)),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.blue.shade700,
// //                         foregroundColor: Colors.white,
// //                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             const SizedBox(height: 30),
// //             Row(
// //               children: [
// //                 Expanded(
// //                   child: _actionButton(
// //                     onPressed: () => _scanQrCode(context),
// //                     icon: Icons.qr_code_scanner,
// //                     label: "Verify QR",
// //                     color: Colors.black,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 15),
// //                 Expanded(
// //                   child: _actionButton(
// //                     onPressed: () {
// //                       Provider.of<TaskProvider>(context, listen: false).updateTaskStatus(task['_id'], 'completed');
// //                       Navigator.pop(context);
// //                     },
// //                     icon: Icons.check_circle,
// //                     label: "Complete",
// //                     color: Colors.green.shade700,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 20),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // --- UI BUILDING BLOCKS ---

// //   Widget _buildStatusHeader(String status, String id) {
// //     bool isDone = status == 'completed';
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //       children: [
// //         Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Text("TASK ID", style: TextStyle(color: Colors.grey.shade500, letterSpacing: 1.2, fontSize: 11)),
// //             Text("#${id.substring(id.length - 8).toUpperCase()}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
// //           ],
// //         ),
// //         Container(
// //           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
// //           decoration: BoxDecoration(
// //             color: isDone ? Colors.green.shade50 : Colors.orange.shade50,
// //             borderRadius: BorderRadius.circular(20),
// //             border: Border.all(color: isDone ? Colors.green : Colors.orange),
// //           ),
// //           child: Text(
// //             status.toUpperCase(),
// //             style: TextStyle(color: isDone ? Colors.green.shade700 : Colors.orange.shade700, fontWeight: FontWeight.bold, fontSize: 12),
// //           ),
// //         )
// //       ],
// //     );
// //   }

// //   BoxDecoration _cardStyle() {
// //     return BoxDecoration(
// //       color: Colors.white,
// //       borderRadius: BorderRadius.circular(20),
// //       boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5))],
// //     );
// //   }

// //   Widget _infoTile(IconData icon, String label, String value, Color iconColor) {
// //     return Row(
// //       children: [
// //         Container(
// //           padding: const EdgeInsets.all(10),
// //           decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
// //           child: Icon(icon, color: iconColor, size: 20),
// //         ),
// //         const SizedBox(width: 15),
// //         Expanded(
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
// //               Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _actionButton({required VoidCallback onPressed, required IconData icon, required String label, required Color color}) {
// //     return SizedBox(
// //       height: 60,
// //       child: ElevatedButton.icon(
// //         onPressed: onPressed,
// //         icon: Icon(icon, size: 20),
// //         label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor: color,
// //           foregroundColor: Colors.white,
// //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
// //           elevation: 0,
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // --- SCANNER OVERLAY WIDGET ---
// // class QRScannerOverlay extends StatelessWidget {
// //   final Function(String) onScan;
// //   const QRScannerOverlay({super.key, required this.onScan});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text('Scan Citizen QR'), backgroundColor: Colors.white, foregroundColor: Colors.black),
// //       body: Stack(
// //         children: [
// //           MobileScanner(
// //             controller: MobileScannerController(detectionSpeed: DetectionSpeed.noDuplicates),
// //             onDetect: (capture) {
// //               final barcode = capture.barcodes.first;
// //               if (barcode.rawValue != null) {
// //                 onScan(barcode.rawValue!);
// //               }
// //             },
// //           ),
// //           // Visual Scanning Box
// //           Center(
// //             child: Container(
// //               width: 260,
// //               height: 260,
// //               decoration: BoxDecoration(
// //                 border: Border.all(color: Colors.green, width: 4),
// //                 borderRadius: BorderRadius.circular(24),
// //               ),
// //             ),
// //           ),
// //           const Positioned(
// //             bottom: 60,
// //             left: 0,
// //             right: 0,
// //             child: Text(
// //               "Position the QR code inside the frame",
// //               textAlign: TextAlign.center,
// //               style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500, shadows: [Shadow(blurRadius: 10)]),
// //             ),
// //           )
// //         ],
// //       ),
// //     );
// //   }
// // }
// import 'dart:convert';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../../providers/task_provider.dart';
// import '../../providers/profile_provider.dart';
// import 'scanned_user_detail_screen.dart';

// class TaskDetailScreen extends StatelessWidget {
//   final Map<String, dynamic> task;
//   const TaskDetailScreen({super.key, required this.task});

//   // --- 1. Base64 Image Decoder & Renderer ---
//   Widget _buildWasteImage(String? base64String) {
//     // Check if the string is actually provided
//     if (base64String == null || base64String.isEmpty || base64String == "null") {
//       return _imagePlaceholder("No Waste Image Provided");
//     }

//     try {
//       // Step A: Remove Data URI prefix if present (e.g., "data:image/png;base64,")
//       String cleanBase64 = base64String.contains(',') 
//           ? base64String.split(',').last 
//           : base64String;

//       // Step B: Clean whitespace/newlines and fix padding if necessary
//       cleanBase64 = cleanBase64.trim().replaceAll('\n', '').replaceAll('\r', '');
      
//       // Step C: Decode Base64 string to Bytes
//       Uint8List bytes = base64Decode(cleanBase64);

//       // Step D: Return the Image Widget
//       return ClipRRect(
//         borderRadius: BorderRadius.circular(16),
//         child: Image.memory(
//           bytes,
//           height: 220,
//           width: double.infinity,
//           fit: BoxFit.cover, // Ensures the image fills the area beautifully
//           errorBuilder: (context, error, stackTrace) {
//             print("Image Build Error: $error");
//             return _imagePlaceholder("Invalid Image Data");
//           },
//         ),
//       );
//     } catch (e) {
//       print("Base64 Decoding Error: $e");
//       return _imagePlaceholder("Error decoding image");
//     }
//   }

//   // Placeholder for when image fails or is missing
//   Widget _imagePlaceholder(String message) {
//     return Container(
//       height: 200,
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.grey.shade200,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(Icons.image_not_supported_outlined, size: 50, color: Colors.grey.shade400),
//           const SizedBox(height: 8),
//           Text(message, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
//         ],
//       ),
//     );
//   }

//   // --- 2. QR Scan & User ID Validation ---
//   void _scanQrCode(BuildContext context) {
//     final String expectedUserId = task['requestId']?['userId']?['_id']?.toString() ?? '';

//     if (expectedUserId.isEmpty) {
//       _showError(context, "Error: Task data is missing User ID.");
//       return;
//     }

//     Navigator.of(context).push(
//       MaterialPageRoute(
//         builder: (context) => QRScannerOverlay(
//           onScan: (scannedValue) => Navigator.pop(context, scannedValue),
//         ),
//       ),
//     ).then((scannedValue) async {
//       if (scannedValue == null || scannedValue.isEmpty) return;

//       String scannedId = '';
//       try {
//         // Handle Multi-format QR (JSON, Table Text, or Raw ID)
//         if (scannedValue.startsWith('{')) {
//           Map<String, dynamic> data = jsonDecode(scannedValue);
//           scannedId = (data['id'] ?? data['_id'] ?? '').toString();
//         } 
//         else if (scannedValue.contains('ID      :')) {
//           // Extracts ID from the "Identity Table" format
//           final RegExp idRegex = RegExp(r"ID\s+:\s+([^\n]+)");
//           final match = idRegex.firstMatch(scannedValue);
//           if (match != null) scannedId = match.group(1)!.trim();
//         } 
//         else {
//           scannedId = scannedValue.trim();
//         }

//         // Validate Identity
//         if (scannedId.toLowerCase() != expectedUserId.toLowerCase()) {
//           _showError(context, "Identity Mismatch! This QR belongs to another user.");
//           return;
//         }

//         // Fetch user from DB and Navigate
//         _showLoading(context);
//         final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
//         await profileProvider.fetchUserDetails(scannedId);
        
//         if (context.mounted) Navigator.pop(context); // Close loading

//         if (context.mounted && profileProvider.scannedUser != null) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ScannedUserDetailScreen(user: profileProvider.scannedUser!),
//             ),
//           );
//         }
//       } catch (e) {
//         _showError(context, "Scanning Error: Invalid Data Format");
//       }
//     });
//   }

//   // --- 3. UI Helpers ---
//   void _showError(BuildContext context, String msg) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
//   }

//   void _showLoading(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => const Center(child: CircularProgressIndicator(color: Colors.green)),
//     );
//   }

//   Future<void> _openGoogleMaps(BuildContext context) async {
//     final userLocation = task['requestId']?['userId']?['location'];
//     if (userLocation != null && userLocation['coordinates'] != null) {
//       final List coords = userLocation['coordinates'];
//       final String url = "https://www.google.com/maps/search/?api=1&query=${coords[1]},${coords[0]}";
//       final Uri uri = Uri.parse(url);
//       if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final String wasteType = task['requestId']?['classification'] ?? 'General';
//     final String wasteImageBase64 = task['requestId']?['wasteImage'] ?? '';
//     final String customerName = task['requestId']?['userId']?['name'] ?? 'Unknown';
//     final String address = task['requestId']?['userId']?['address'] ?? 'No Address';
//     final String status = task['status'] ?? 'pending';

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8FAF8),
//       appBar: AppBar(
//         title: const Text('Task Summary', style: TextStyle(fontWeight: FontWeight.bold)),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0.5,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildStatusHeader(status, task['_id'].toString()),
//             const SizedBox(height: 20),
//             const Text("Waste Image", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 10),
            
//             // SHOW THE CONVERTED IMAGE HERE
//             _buildWasteImage(wasteImageBase64),
            
//             const SizedBox(height: 25),
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: _cardStyle(),
//               child: Column(
//                 children: [
//                   _infoTile(Icons.recycling, "Waste Category", wasteType, Colors.green),
//                   const Divider(height: 30),
//                   _infoTile(Icons.person_pin, "Citizen Name", customerName, Colors.blue),
//                   const Divider(height: 30),
//                   _infoTile(Icons.map_outlined, "Address", address, Colors.orange),
//                   const SizedBox(height: 20),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton.icon(
//                       onPressed: () => _openGoogleMaps(context),
//                       icon: const Icon(Icons.directions),
//                       label: const Text("Navigate to Pickup", style: TextStyle(fontWeight: FontWeight.bold)),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blue.shade700,
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 30),
//             Row(
//               children: [
//                 Expanded(
//                   child: _actionButton(
//                     onPressed: () => _scanQrCode(context),
//                     icon: Icons.qr_code_scanner,
//                     label: "Verify QR",
//                     color: Colors.black,
//                   ),
//                 ),
//                 const SizedBox(width: 15),
//                 Expanded(
//                   child: _actionButton(
//                     onPressed: () {
//                       Provider.of<TaskProvider>(context, listen: false).updateTaskStatus(task['_id'], 'completed');
//                       Navigator.pop(context);
//                     },
//                     icon: Icons.check_circle,
//                     label: "Complete",
//                     color: Colors.green.shade700,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   // UI Components (Same as your provided code)
//   Widget _buildStatusHeader(String status, String id) {
//     bool isDone = status == 'completed';
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//           Text("TASK ID", style: TextStyle(color: Colors.grey.shade500, letterSpacing: 1.2, fontSize: 11)),
//           Text("#${id.substring(id.length - 8).toUpperCase()}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//         ]),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
//           decoration: BoxDecoration(
//             color: isDone ? Colors.green.shade50 : Colors.orange.shade50,
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: isDone ? Colors.green : Colors.orange),
//           ),
//           child: Text(status.toUpperCase(), style: TextStyle(color: isDone ? Colors.green.shade700 : Colors.orange.shade700, fontWeight: FontWeight.bold, fontSize: 12)),
//         )
//       ],
//     );
//   }

//   BoxDecoration _cardStyle() => BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5))]);

//   Widget _infoTile(IconData icon, String label, String value, Color iconColor) {
//     return Row(children: [
//       Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: iconColor, size: 20)),
//       const SizedBox(width: 15),
//       Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)), Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15))]))
//     ]);
//   }

//   Widget _actionButton({required VoidCallback onPressed, required IconData icon, required String label, required Color color}) {
//     return SizedBox(height: 60, child: ElevatedButton.icon(onPressed: onPressed, icon: Icon(icon, size: 20), label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)), style: ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), elevation: 0)));
//   }
// }

// // SCANNER OVERLAY (Omitted for brevity, same as previous step)
// class QRScannerOverlay extends StatelessWidget {
//   final Function(String) onScan;
//   const QRScannerOverlay({super.key, required this.onScan});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Scan Citizen QR'), backgroundColor: Colors.white, foregroundColor: Colors.black),
//       body: Stack(children: [
//         MobileScanner(onDetect: (capture) {
//           final barcode = capture.barcodes.first;
//           if (barcode.rawValue != null) onScan(barcode.rawValue!);
//         }),
//         Center(child: Container(width: 260, height: 260, decoration: BoxDecoration(border: Border.all(color: Colors.green, width: 4), borderRadius: BorderRadius.circular(24)))),
//       ]),
//     );
//   }
// }
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../providers/task_provider.dart';
import '../../providers/profile_provider.dart';
import 'scanned_user_detail_screen.dart';

class TaskDetailScreen extends StatelessWidget {
  final Map<String, dynamic> task;
  const TaskDetailScreen({super.key, required this.task});

  // --- 1. Base64 Image Decoder & Renderer ---
  Widget _buildWasteImage(String? base64String) {
    if (base64String == null || base64String.isEmpty || base64String == "null") {
      return _imagePlaceholder("No Image Provided");
    }

    try {
      String cleanBase64 = base64String.contains(',') 
          ? base64String.split(',').last 
          : base64String;

      cleanBase64 = cleanBase64.trim().replaceAll('\n', '').replaceAll('\r', '');
      Uint8List bytes = base64Decode(cleanBase64);

      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.memory(
          bytes,
          height: 220,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _imagePlaceholder("Invalid Image Data");
          },
        ),
      );
    } catch (e) {
      return _imagePlaceholder("Error decoding image");
    }
  }

  Widget _imagePlaceholder(String message) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_not_supported_outlined, size: 50, color: Colors.grey.shade400),
          const SizedBox(height: 8),
          Text(message, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
        ],
      ),
    );
  }

  // --- 2. QR Scan & User ID Validation (LOGIC UNCHANGED) ---
  void _scanQrCode(BuildContext context) {
    // Dynamic lookup for User ID based on which object exists
    final source = task['requestId'] ?? task['donationId'];
    final String expectedUserId = source?['userId']?['_id']?.toString() ?? '';

    if (expectedUserId.isEmpty) {
      _showError(context, "Error: Task data is missing User ID.");
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => QRScannerOverlay(
          onScan: (scannedValue) => Navigator.pop(context, scannedValue),
        ),
      ),
    ).then((scannedValue) async {
      if (scannedValue == null || scannedValue.isEmpty) return;

      String scannedId = '';
      try {
        if (scannedValue.startsWith('{')) {
          Map<String, dynamic> data = jsonDecode(scannedValue);
          scannedId = (data['id'] ?? data['_id'] ?? '').toString();
        } 
        else if (scannedValue.contains('ID      :')) {
          final RegExp idRegex = RegExp(r"ID\s+:\s+([^\n]+)");
          final match = idRegex.firstMatch(scannedValue);
          if (match != null) scannedId = match.group(1)!.trim();
        } 
        else {
          scannedId = scannedValue.trim();
        }

        if (scannedId.toLowerCase() != expectedUserId.toLowerCase()) {
          _showError(context, "Identity Mismatch! This QR belongs to another user.");
          return;
        }

        _showLoading(context);
        final profileProvider = Provider.of<ProfileProvider>(context, listen: false);
        await profileProvider.fetchUserDetails(scannedId);
        
        if (context.mounted) Navigator.pop(context);

        if (context.mounted && profileProvider.scannedUser != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ScannedUserDetailScreen(user: profileProvider.scannedUser!),
            ),
          );
        }
      } catch (e) {
        _showError(context, "Scanning Error: Invalid Data Format");
      }
    });
  }

  // --- 3. UI Helpers & Navigation ---
  void _showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }

  void _showLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator(color: Colors.green)),
    );
  }

  Future<void> _openGoogleMaps(BuildContext context) async {
    final source = task['requestId'] ?? task['donationId'];
    final userLocation = source?['userId']?['location'];
    
    if (userLocation != null && userLocation['coordinates'] != null) {
      final List coords = userLocation['coordinates'];
      // Index 1 is Lat, Index 0 is Lng
      final String url = "https://www.google.com/maps/search/?api=1&query=${coords[1]},${coords[0]}";
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Determine the source of nested data (is it a requestId or donationId?)
    final bool isRequest = task['requestId'] != null;
    final source = isRequest ? task['requestId'] : task['donationId'];

    // EXTRACT CORRECT ADDRESS AND DATA
    final String address = source?['userId']?['address'] ?? 'No Address Provided';
    final String customerName = source?['userId']?['name'] ?? 'Unknown Citizen';
    final String itemCategory = isRequest 
        ? (source?['classification'] ?? 'General Waste') 
        : (source?['itemType'] ?? 'Donation Item');
    
    // In your JSON, the image is stored in the "image" field
    final String itemImageBase64 = source?['image'] ?? '';
    
    final String status = task['status'] ?? 'pending';
    final String fullId = task['_id'].toString();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      appBar: AppBar(
        title: const Text('Task Summary', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusHeader(status, fullId),
            const SizedBox(height: 20),
            Text(isRequest ? "Waste Image" : "Donation Image", 
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            
            _buildWasteImage(itemImageBase64),
            
            const SizedBox(height: 25),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: _cardStyle(),
              child: Column(
                children: [
                  _infoTile(
                    isRequest ? Icons.recycling : Icons.volunteer_activism, 
                    isRequest ? "Waste Category" : "Donation Type", 
                    itemCategory.toUpperCase(), 
                    Colors.green
                  ),
                  const Divider(height: 30),
                  _infoTile(Icons.person_pin, "Citizen Name", customerName, Colors.blue),
                  const Divider(height: 30),
                  
                  // CORRECT ADDRESS SHOWING HERE
                  _infoTile(Icons.map_outlined, "Pickup Address", address, Colors.orange),
                  
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () => _openGoogleMaps(context),
                      icon: const Icon(Icons.directions),
                      label: const Text("Navigate to Pickup", style: TextStyle(fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade700,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: _actionButton(
                    onPressed: () => _scanQrCode(context),
                    icon: Icons.qr_code_scanner,
                    label: "Verify QR",
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _actionButton(
                    onPressed: () {
                      Provider.of<TaskProvider>(context, listen: false).updateTaskStatus(task['_id'], 'completed');
                      Navigator.pop(context);
                    },
                    icon: Icons.check_circle,
                    label: "Complete",
                    color: Colors.green.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusHeader(String status, String id) {
    bool isDone = status == 'completed';
    String displayId = id.length > 8 ? id.substring(id.length - 8).toUpperCase() : id.toUpperCase();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text("TASK ID", style: TextStyle(color: Colors.grey.shade500, letterSpacing: 1.2, fontSize: 11)),
          Text("#$displayId", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ]),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: isDone ? Colors.green.shade50 : Colors.orange.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isDone ? Colors.green : Colors.orange),
          ),
          child: Text(status.toUpperCase(), style: TextStyle(color: isDone ? Colors.green.shade700 : Colors.orange.shade700, fontWeight: FontWeight.bold, fontSize: 12)),
        )
      ],
    );
  }

  BoxDecoration _cardStyle() => BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5))]);

  Widget _infoTile(IconData icon, String label, String value, Color iconColor) {
    return Row(children: [
      Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: iconColor, size: 20)),
      const SizedBox(width: 15),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)), Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15))]))
    ]);
  }

  Widget _actionButton({required VoidCallback onPressed, required IconData icon, required String label, required Color color}) {
    return SizedBox(height: 60, child: ElevatedButton.icon(onPressed: onPressed, icon: Icon(icon, size: 20), label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)), style: ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), elevation: 0)));
  }
}

// SCANNER OVERLAY (LOGIC UNCHANGED)
class QRScannerOverlay extends StatelessWidget {
  final Function(String) onScan;
  const QRScannerOverlay({super.key, required this.onScan});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Citizen QR'), backgroundColor: Colors.white, foregroundColor: Colors.black),
      body: Stack(children: [
        MobileScanner(onDetect: (capture) {
          final barcode = capture.barcodes.first;
          if (barcode.rawValue != null) onScan(barcode.rawValue!);
        }),
        Center(child: Container(width: 260, height: 260, decoration: BoxDecoration(border: Border.all(color: Colors.green, width: 4), borderRadius: BorderRadius.circular(24)))),
      ]),
    );
  }
}