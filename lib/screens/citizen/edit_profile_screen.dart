import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:eco_snap/core/app_theme.dart';

class EditProfileScreen extends StatefulWidget {
  final String userId; // Add this to make it dynamic
  final String currentName;
  final String currentEmail;
  final String currentPhone;
  final String currentAddress;
  final String? currentProfileImage;
  final List<dynamic>? currentCoordinates;

  const EditProfileScreen({
    super.key,
    required this.userId, // Pass the ID from the profile screen
    required this.currentName,
    required this.currentEmail,
    required this.currentPhone,
    required this.currentAddress,
    this.currentProfileImage,
    this.currentCoordinates,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  late TextEditingController _latController;
  late TextEditingController _lngController;
  
  String? _base64Image;
  bool _isLoading = false;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentName);
    _emailController = TextEditingController(text: widget.currentEmail);
    _phoneController = TextEditingController(text: widget.currentPhone);
    _addressController = TextEditingController(text: widget.currentAddress);
    
    // Note: GeoJSON usually expects [Longitude, Latitude]
    // But based on your example: [8.5577 (Lat), 76.876 (Lng)]
    if (widget.currentCoordinates != null && widget.currentCoordinates!.length >= 2) {
      _latController = TextEditingController(text: widget.currentCoordinates![0].toString());
      _lngController = TextEditingController(text: widget.currentCoordinates![1].toString());
    } else {
      _latController = TextEditingController();
      _lngController = TextEditingController();
    }
    
    _base64Image = widget.currentProfileImage;
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final url = Uri.parse('https://eco-snap-delta.vercel.app/api/users/${widget.userId}');

    final Map<String, dynamic> updateData = {
      "name": _nameController.text,
      "email": _emailController.text,
      "phone": _phoneController.text,
      "address": _addressController.text,
      "profileImage": _base64Image,
      "location": {
        "type": "Point",
        "coordinates": [
          double.tryParse(_latController.text) ?? 0.0,
          double.tryParse(_lngController.text) ?? 0.0,
        ]
      }
    };

    try {
      final response = await http.put(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(updateData),
      );

      debugPrint("Status Code: ${response.statusCode}");
      debugPrint("Response Body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile updated successfully!')),
          );
          Navigator.pop(context, true); // Pass 'true' to indicate data changed
        }
      } else {
        throw Exception('Server returned ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      debugPrint("Error updating profile: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // Helper to pick image
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 40); // Lower quality to avoid large payload errors

    if (image != null) {
      Uint8List bytes = await image.readAsBytes();
      setState(() {
        _base64Image = "data:image/jpeg;base64,${base64Encode(bytes)}";
      });
    }
  }

  // Helper to get location
  Future<void> _getCurrentLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    Position position = await Geolocator.getCurrentPosition();
    setState(() {
      _latController.text = position.latitude.toString();
      _lngController.text = position.longitude.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey[200],
                        backgroundImage: (_base64Image != null && _base64Image!.contains(','))
                            ? MemoryImage(base64Decode(_base64Image!.split(',').last))
                            : null,
                        child: _base64Image == null ? const Icon(Icons.camera_alt) : null,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(_nameController, 'Name', Icons.person),
                    const SizedBox(height: 15),
                    _buildTextField(_emailController, 'Email', Icons.email),
                    const SizedBox(height: 15),
                    _buildTextField(_phoneController, 'Phone', Icons.phone),
                    const SizedBox(height: 15),
                    _buildTextField(_addressController, 'Address', Icons.home),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(child: _buildTextField(_latController, 'Lat', Icons.map, isNumber: true)),
                        const SizedBox(width: 10),
                        Expanded(child: _buildTextField(_lngController, 'Lng', Icons.explore, isNumber: true)),
                      ],
                    ),
                    TextButton.icon(
                      onPressed: _getCurrentLocation,
                      icon: const Icon(Icons.my_location),
                      label: const Text("Get GPS Location"),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: AppTColors.primaryGreen),
                        onPressed: _updateProfile,
                        child: const Text('UPDATE PROFILE', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool isNumber = false}) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (val) => val!.isEmpty ? 'Required' : null,
    );
  }
}