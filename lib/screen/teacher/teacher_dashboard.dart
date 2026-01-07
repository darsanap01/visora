import 'package:flutter/material.dart';
import 'package:visora/screen/teacher/uploadmodelscreen.dart';

class TeacherDashboard extends StatelessWidget {
  const TeacherDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Teacher Dashboard')),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) =>  UploadModelPage())),
            child: const Text('Upload 3D Model (mock)'),
          ),
          const SizedBox(height: 12),
          const Text('(Teachers can upload .glb to Firebase Storage and create lesson entries.)'),
        ]),
      ),
    );
  }
}
