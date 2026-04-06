import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadImage(File file) async {
    String fileName = DateTime.now().toString();
    Reference ref = _storage.ref().child('images/$fileName');

    await ref.putFile(file);
    return await ref.getDownloadURL();
  }
}
