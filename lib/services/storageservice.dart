import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadModel(File file, String filename) async {
    final ref = _storage.ref().child('models/$filename');
    final task = await ref.putFile(file);
    return await ref.getDownloadURL();
  }
}
