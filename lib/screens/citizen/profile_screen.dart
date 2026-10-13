
import 'dart:convert';
import 'dart:typed_data';
import 'package:eco_snap/core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/historyprovider.dart';
import '../auth/role_selection_screen.dart';
import 'edit_profile_screen.dart'; // Import the new screen

class CitizenProfileScreen extends StatefulWidget {
  const CitizenProfileScreen({super.key});

  @override
  State<CitizenProfileScreen> createState() => _CitizenProfileScreenState();
}

class _CitizenProfileScreenState extends State<CitizenProfileScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    
    _controller.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshData();
    });
  }

  void _refreshData() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final userId = authProvider.user?.id ?? "697c872594a65e273d480e2c"; 
    Provider.of<HistoryProvider>(context, listen: false).fetchCitizenHistory(userId);
  }

  ImageProvider? _getProfileImage(String? base64String) {
    if (base64String == null || base64String.isEmpty) return null;
    try {
      String cleanBase64 = base64String.contains(',') ? base64String.split(',').last : base64String;
      Uint8List bytes = base64Decode(cleanBase64);
      return MemoryImage(bytes);
    } catch (e) {
      return null;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final historyProvider = Provider.of<HistoryProvider>(context);
    final user = historyProvider.citizenData;
    final isLoading = historyProvider.isLoading;

    final String name = user?.name ?? 'User';
    final String email = user?.email ?? 'No email';
    final String phone = user?.phone ?? 'Not set';
    final String address = user?.address ?? 'Not set';

    final ImageProvider? profileImageProvider = _getProfileImage(user?.profileImage);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(height: 280, decoration: BoxDecoration(color: AppTColors.primaryGreen)),
          
          SafeArea(
            child: isLoading 
            ? const Center(child: CircularProgressIndicator(color: Colors.white))
            : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    children: [
                       const Text(
                        'My Profile',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 30),
                      
                      // --- PROFILE CARD START ---
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, 10))],
                        ),
                        child: Column(
                          children: [
                            // Header Row with Edit Button
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.end,
//                               children: [
//                                 InkWell(
//                                   onTap: (){
//                                   // Inside CitizenProfileScreen's InkWell onTap:
// Navigator.push(
//   context,
//   MaterialPageRoute(
//     builder: (_) => EditProfileScreen(
//       currentName: name,
//       currentEmail: email,
//       currentPhone: phone,
//       currentAddress: address,
//       currentProfileImage: user?.profileImage,
//       // Pass the coordinates from the user model
//       currentCoordinates: user?.coordinates,
//       userId: user?.id ?? "6982d9c6ff06d0bb2b62d670", // Fallback to a default ID if user is null
//     ),
//   ),
// ).then((_) {
//   _refreshData();
// });
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.all(8),
//                                     decoration: BoxDecoration(
//                                       color: Colors.grey.shade100,
//                                       shape: BoxShape.circle,
//                                     ),
//                                     child: const Icon(Icons.edit, size: 20, color: Colors.blueGrey),
//                                   ),
//                                 ),
//                               ],
//                             ),
                            
                            // Profile Image
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 130, height: 130,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.green.shade50, width: 4),
                                  ),
                                ),
                                CircleAvatar(
                                  radius: 60,
                                  backgroundColor: Colors.green.shade50,
                                  backgroundImage: profileImageProvider,
                                  child: profileImageProvider == null
                                      ? Text(name.isNotEmpty ? name[0].toUpperCase() : 'U', style: const TextStyle(fontSize: 48, color: Colors.green))
                                      : null,
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
                            const SizedBox(height: 4),
                            Text(email, style: TextStyle(color: Colors.grey.shade500, fontSize: 14)),
                          ],
                        ),
                      ),
                      // --- PROFILE CARD END ---

                      const SizedBox(height: 24),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
                        ),
                        child: Column(
                          children: [
                            _buildProfileItem(Icons.phone_outlined, 'Phone Number', phone),
                            Divider(height: 1, indent: 60, endIndent: 20, color: Colors.grey.shade100),
                            _buildProfileItem(Icons.location_on_outlined, 'Address', address),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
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
                            // Provider.of<AuthProvider>(context, listen: false).logout();
                            // Navigator.of(context).pushAndRemoveUntil(
                            //   MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
                            //   (route) => false,
                            // );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade50,
                            foregroundColor: Colors.red.shade700,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.logout_rounded),
                              SizedBox(width: 8),
                              Text('Logout', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildProfileItem(IconData icon, String title, String value) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: Colors.green.shade700, size: 22),
      ),
      title: Text(title, style: TextStyle(color: Colors.grey.shade500, fontSize: 12, fontWeight: FontWeight.w500)),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black87)),
      ),
    );
  }
}