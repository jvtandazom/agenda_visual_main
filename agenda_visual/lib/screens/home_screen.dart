import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import '../services/firestore_service.dart';
import '../services/storage_service.dart';

class HomeScreen extends StatelessWidget {
  final FirestoreService firestore = FirestoreService();
  final StorageService storage = StorageService();

  Future<void> addTask() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    Position position = await Geolocator.getCurrentPosition();

    String imageUrl = '';
    if (pickedFile != null) {
      imageUrl = await storage.uploadImage(File(pickedFile.path));
    }

    await firestore.addTask({
      'title': 'Nueva tarea',
      'description': 'Descripción ejemplo',
      'imageUrl': imageUrl,
      'lat': position.latitude,
      'lng': position.longitude,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tareas")),
      floatingActionButton: FloatingActionButton(
        onPressed: addTask,
        child: Icon(Icons.add),
      ),
      body: StreamBuilder(
        stream: firestore.getTasks(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return CircularProgressIndicator();

          var docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              var task = docs[index];

              return ListTile(
                title: Text(task['title']),
                subtitle: Text(task['description']),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => firestore.deleteTask(task.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
