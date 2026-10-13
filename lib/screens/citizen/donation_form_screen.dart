import 'package:eco_snap/core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import '../../providers/auth_provider.dart';
import '../../providers/donation_provider.dart';

class DonationFormScreen extends StatefulWidget {
  const DonationFormScreen({super.key});

  @override
  State<DonationFormScreen> createState() => _DonationFormScreenState();
}

class _DonationFormScreenState extends State<DonationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _itemTypeController = TextEditingController();
  final _descriptionController = TextEditingController();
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
            content: Text('Please upload an image of the item.',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }

      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final donationProvider = Provider.of<DonationProvider>(context, listen: false);

      if (authProvider.user == null) return;

      final success = await donationProvider.createDonationRequest(
        userId: authProvider.user!.id,
        itemType: _itemTypeController.text.trim(),
        description: _descriptionController.text.trim(),
        imagePath: _imageFile!.path,
      );

      if (success) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            
            content: Text('Donation request submitted successfully!',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),), backgroundColor: AppTColors.primaryGreen,behavior: SnackBarBehavior.floating,),
        );
        _itemTypeController.clear();
        _descriptionController.clear();
        setState(() {
          _imageFile = null;
        });
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to submit request. Try again.',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),), backgroundColor: Colors.red,behavior: SnackBarBehavior.floating,),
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
             Text('Donate Items', style: Theme.of(context).textTheme.titleLarge),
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
            TextFormField(
              controller: _itemTypeController,
              decoration: const InputDecoration(labelText: 'Item Type (e.g., Clothes, Toys)', prefixIcon: Icon(Icons.card_giftcard)),
              validator: (value) => value!.isEmpty ? 'Please enter item type' : null,
            ),
            const SizedBox(height: 16),
             TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description', prefixIcon: Icon(Icons.description)),
              maxLines: 3,
              validator: (value) => value!.isEmpty ? 'Please enter description' : null,
            ),
            const SizedBox(height: 24),
            Consumer<DonationProvider>(
              builder: (context, provider, child) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppTColors.primaryGreen),
                  onPressed: provider.isLoading ? null : _submit,
                  child: provider.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Donate Item'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
