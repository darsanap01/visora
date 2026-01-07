import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:visora/services/storageservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UploadModelPage extends StatefulWidget {
  const UploadModelPage({super.key});

  @override
  State<UploadModelPage> createState() => _UploadModelPageState();
}

class _UploadModelPageState extends State<UploadModelPage> {
  final StorageService _storage = StorageService();
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  bool _isUploading = false;

  Future<void> _pickAndUpload() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['glb']);
    if (result == null) return;

    final file = File(result.files.single.path!);
    final filename = result.files.single.name;
    setState(() => _isUploading = true);
    final url = await _storage.uploadModel(file, filename);
    await _db.collection('models').add({
      'name': filename,
      'url': url,
      'uploadedAt': FieldValue.serverTimestamp(),
      'approved': false, 
    });
    setState(() => _isUploading = false);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Uploaded (pending approval)')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload 3D Model')),
      body: Center(
        child: _isUploading ? const CircularProgressIndicator() : ElevatedButton(onPressed: _pickAndUpload, child: const Text('Pick .glb and Upload')),
      ),
    );
  }
}
