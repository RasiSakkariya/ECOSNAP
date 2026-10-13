// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../providers/auth_provider.dart';
// import '../auth/role_selection_screen.dart';
// import '../common/complaint_screen.dart';

// class WorkerProfileScreen extends StatefulWidget {
//   const WorkerProfileScreen({super.key});

//   @override
//   State<WorkerProfileScreen> createState() => _WorkerProfileScreenState();
// }

// class _WorkerProfileScreenState extends State<WorkerProfileScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final user = Provider.of<AuthProvider>(context).user;

//     // Dummy Data logic
//     final String name = user?.name.isNotEmpty == true ? user!.name : 'Manu';
//     final String email = user?.email.isNotEmpty == true ? user!.email : 'santhoshr.sics@gmail.com';
//     final String phone = user?.phone?.isNotEmpty == true ? user!.phone! : '9446847055';
//     final String empId = user?.employeeId?.isNotEmpty == true ? user!.employeeId! : 'TXT-68-78-85';

//     return Scaffold(
//       backgroundColor: Colors.grey.shade50,
//       appBar: AppBar(
//         title: const Text('My Profile'),
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(24),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(24),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 15,
//                     offset: const Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   CircleAvatar(
//                     radius: 50,
//                     backgroundColor: Colors.blue.shade100,
//                     backgroundImage: user?.profileImage != null
//                         ? NetworkImage(user!.profileImage!)
//                         : null,
//                     child: user?.profileImage == null
//                         ? Text(
//                             name.isNotEmpty ? name[0] : '?',
//                             style: const TextStyle(fontSize: 40, color: Colors.blue),
//                           )
//                         : null,
//                   ),
//                   const SizedBox(height: 16),
//                   Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//                   Text(email, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
//                   const SizedBox(height: 8),
//                   Chip(
//                     label: Text(empId, style: const TextStyle(color: Colors.white)),
//                     backgroundColor: Colors.blue,
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 32),

//             Container(
//               // info container
//               decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
//               child: Column(
//                 children: [
//                   ListTile(
//                     leading: const Icon(Icons.phone, color: Colors.blue),
//                     title: const Text('Phone'),
//                     subtitle: Text(phone),
//                   ),
//                   ListTile(
//                     leading: const Icon(Icons.badge, color: Colors.blue),
//                     title: const Text('Employee ID'),
//                     subtitle: Text(empId),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 24),

//             Container(
//               decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
//               child: ListTile(
//                 leading: const Icon(Icons.report_problem, color: Colors.orange),
//                 title: const Text('Report User Issue'),
//                 trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
//                 onTap: () {
//                   Navigator.push(context, MaterialPageRoute(builder: (_) => const ComplaintScreen(isUser: false)));
//                 },
//               ),
//             ),

//             const SizedBox(height: 32),
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 onPressed: () {
//                   Provider.of<AuthProvider>(context, listen: false).logout();
//                   Navigator.of(context).pushAndRemoveUntil(
//                     MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
//                     (route) => false,
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.red.shade50,
//                   foregroundColor: Colors.red,
//                   elevation: 0,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 ),
//                 child: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:convert'; // For base64 decoding
import 'package:eco_snap/core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/worker_history_provider.dart'; // Ensure this path is correct
import '../auth/role_selection_screen.dart';
import '../common/complaint_screen.dart';

class WorkerProfileScreen extends StatefulWidget {
  const WorkerProfileScreen({super.key});

  @override
  State<WorkerProfileScreen> createState() => _WorkerProfileScreenState();
}

class _WorkerProfileScreenState extends State<WorkerProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch history/user data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      // Assuming your AuthProvider user model has an 'id' or '_id'
      final userId = authProvider.user?.id ?? "69805219ec7e4c4f6979b37e"; 
      
      Provider.of<WorkerHistoryProvider>(context, listen: false)
          .fetchWorkerHistory(userId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final historyProvider = Provider.of<WorkerHistoryProvider>(context);
    final user = historyProvider.data?.user; // Data from the history API

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: historyProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : historyProvider.errorMessage.isNotEmpty
              ? Center(child: Text(historyProvider.errorMessage))
              : user == null
                  ? const Center(child: Text("No Profile Data Found"))
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: AppTColors.primaryGreen,
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 15,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                _buildProfileImage(user.profileImage),
                                const SizedBox(height: 16),
                                Text(
                                  user.name ?? 'Unknown',
                                  style: const TextStyle(
                                      fontSize: 22, fontWeight: FontWeight.bold,color: Colors.white),
                                ),
                                Text(
                                  user.email ?? '',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 14,),
                                ),
                                const SizedBox(height: 8),
                                Chip(
                                  label: Text(
                                    user.employeeId ?? 'N/A',
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                  backgroundColor: AppTColors.primaryGreen
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16)),
                            child: Column(
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.phone, color: AppTColors.primaryGreen),
                                  title: const Text('Phone'),
                                  subtitle: Text(user.phone ?? 'N/A'),
                                ),
                                ListTile(
                                  leading: const Icon(Icons.badge, color: AppTColors.primaryGreen),
                                  title: const Text('Employee ID'),
                                  subtitle: Text(user.employeeId ?? 'N/A'),
                                ),
                                ListTile(
                                  leading: const Icon(Icons.location_on, color: AppTColors.primaryGreen),
                                  title: const Text('Address'),
                                  subtitle: Text(user.address ?? 'N/A'),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Container(
                          //   decoration: BoxDecoration(
                          //       color: Colors.white,
                          //       borderRadius: BorderRadius.circular(16)),
                          //   child: ListTile(
                          //     leading: const Icon(Icons.report_problem,
                          //         color: Colors.orange),
                          //     title: const Text('Report User Issue'),
                          //     trailing: const Icon(Icons.arrow_forward_ios,
                          //         size: 16, color: Colors.grey),
                          //     onTap: () {
                          //       Navigator.push(
                          //           context,
                          //           MaterialPageRoute(
                          //               builder: (_) =>
                          //                   const ComplaintScreen(isUser: false)));
                          //     },
                          //   ),
                          // ),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                showDialog(context: context, builder: (context) {
                              return AlertDialog(
                                title: const Text('Logout',style: TextStyle(fontWeight: FontWeight.bold),),
                                content: const Text('Are you sure you want to logout?', style: TextStyle(fontWeight: FontWeight.bold),),
                                actions: [
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),side: BorderSide(color: AppTColors.primaryGreen)),backgroundColor: Colors.grey.shade200,foregroundColor: Colors.black,),
                                    onPressed: () => Navigator.of(context).pop(),
                                    child: const Text('Cancel'),
                                  ),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(backgroundColor: AppTColors.primaryGreen),
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                      Provider.of<AuthProvider>(context, listen: false).logout();
                                      Navigator.of(context).pushAndRemoveUntil(
                                        MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
                                        (route) => false,
                                      );
                                    },
                                    child: const Text('Confirm', style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                                  ),
                                ],
                              );
                            });
                                // Provider.of<AuthProvider>(context, listen: false)
                                //     .logout();
                                // Navigator.of(context).pushAndRemoveUntil(
                                //   MaterialPageRoute(
                                //       builder: (_) => const RoleSelectionScreen()),
                                //   (route) => false,
                                // );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red.shade50,
                                foregroundColor: Colors.red,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.logout, color: Colors.red.shade700),
                                  SizedBox(width: 10,),
                                  const Text('Logout',
                                      style: TextStyle(fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
    );
  }

  // Widget to handle the Base64 Profile Image string
  Widget _buildProfileImage(String? base64String) {
    if (base64String == null || !base64String.contains(',')) {
      return CircleAvatar(
        radius: 50,
        backgroundColor: Colors.blue.shade100,
        child: const Icon(Icons.person, size: 50, color: Colors.blue),
      );
    }

    try {
      // API sends: "data:image/png;base64,iVBO..." -> need to split and get part after comma
      final String cleanBase64 = base64String.split(',').last;
      return CircleAvatar(
        radius: 50,
        backgroundImage: MemoryImage(base64Decode(cleanBase64)),
      );
    } catch (e) {
      return CircleAvatar(
        radius: 50,
        backgroundColor: Colors.blue.shade100,
        child: const Icon(Icons.person, size: 50, color: Colors.blue),
      );
    }
  }
}