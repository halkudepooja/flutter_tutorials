import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class ImagePickerDemo extends StatefulWidget {
  const ImagePickerDemo({super.key});

  @override
  State<ImagePickerDemo> createState() => _ImagePickerDemoState();
}

class _ImagePickerDemoState extends State<ImagePickerDemo> {
  final ImagePicker _picker = ImagePicker();
  XFile? _imageFile;

  Future<bool> _requestPermission(Permission permission) async {
    if (await permission.isGranted) return true;
    final status = await permission.request();
    return status.isGranted;
  }

  Future<void> _pickImage(ImageSource source) async {
    bool isPermissionGranted = false;

    if (source == ImageSource.camera) {
      isPermissionGranted = await _requestPermission(Permission.camera);
    } else {
      if (Platform.isAndroid) {
        if (Platform.version.contains("13")) {
          isPermissionGranted = await _requestPermission(Permission.photos);
        } else {
          isPermissionGranted = await _requestPermission(Permission.storage);
        }
      } else {
        isPermissionGranted = await _requestPermission(Permission.photos);
      }
    }

    if (!isPermissionGranted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Permission Denied')),
      );
      return;
    }

    try {
      final pickedFile = await _picker.pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          _imageFile = pickedFile;
        });
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Image Picker Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _imageFile != null
                ? Image.file(File(_imageFile!.path), height: 300)
                : Container(
                    height: 300,
                    width: 300,
                    color: Colors.grey.shade300,
                    child: const Center(child: Text("No image selected")),
                  ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _pickImage(ImageSource.camera),
              child: const Text("Pick from Camera"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => _pickImage(ImageSource.gallery),
              child: const Text("Pick from Gallery"),
            ),
          ],
        ),
      ),
    );
  }
}
