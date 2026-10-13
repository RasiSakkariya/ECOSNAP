
import 'package:eco_snap/core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import '../../providers/auth_provider.dart';
import '../../providers/waste_provider.dart';

class WasteFormScreen extends StatefulWidget {
  const WasteFormScreen({super.key});

  @override
  State<WasteFormScreen> createState() => _WasteFormScreenState();
}

class _WasteFormScreenState extends State<WasteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // 1. Create a variable to hold the selected value
  String? _selectedWasteType; 
  
  // 2. Define the options
  final List<String> _wasteCategories = ['plastic', 'glass'];

  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      if (_imageFile == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.red,
            content: Text('Please upload an image of the waste.',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
        );
        return;
      }

      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final wasteProvider = Provider.of<WasteProvider>(context, listen: false);

      if (authProvider.user == null) return;

      // 3. Use the _selectedWasteType variable here
      final success = await wasteProvider.createWasteRequest(
        userId: authProvider.user!.id,
        classification: _selectedWasteType!, 
        imagePath: _imageFile!.path,
      );

      if (success) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Waste request submitted successfully!',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
            backgroundColor: AppTColors.primaryGreen,
            behavior: SnackBarBehavior.floating,
          ),
        );
        
        // 4. Reset the selection after success
        setState(() {
          _selectedWasteType = null;
          _imageFile = null;
        });
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            
            content: Text('Failed to submit request. Try again.',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),), backgroundColor: Colors.red,behavior: SnackBarBehavior.floating,),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: ListView(
          children: [
            Text('Report Waste', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
             GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 300,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                    image: _imageFile != null 
                        ? DecorationImage(image: FileImage(_imageFile!), fit: BoxFit.cover) 
                        : null,
                  ),
                  child: _imageFile == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.camera_alt, size: 50, color: Colors.grey),
                            Text('Tap to capture/upload image', style: TextStyle(color: Colors.grey.shade600)),
                          ],
                        )
                      : null,
                ),
              ),
            const SizedBox(height: 16),

            // 5. Replace TextFormField with DropdownButtonFormField
            DropdownButtonFormField<String>(
              value: _selectedWasteType,
              decoration: const InputDecoration(
                labelText: 'Select Waste Type',
                prefixIcon: Icon(Icons.category),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: AppTColors.darkGreen)
                ),
                enabledBorder:OutlineInputBorder(
                  borderSide: BorderSide(color: AppTColors.darkGreen)
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppTColors.darkGreen)
                ),  // Optional: adds a border
              ),
              items: _wasteCategories.map((String category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedWasteType = newValue;
                });
              },
              validator: (value) => value == null ? 'Please select a waste type' : null,
            ),

            const SizedBox(height: 24),
            Consumer<WasteProvider>(
              builder: (context, provider, child) {
                return ElevatedButton(
                  
                  onPressed: provider.isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTColors.primaryGreen,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: provider.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : const Text('Submit Request'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}