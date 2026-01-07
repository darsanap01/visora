import 'package:flutter/material.dart';
import 'package:visora/screen/common/arviewer.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Dashboard')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ARViewer(
                  modelUrl:
                    'https://github.com/KhronosGroup/glTF-Sample-Models/raw/main/2.0/Duck/glTF-Binary/Duck.glb'


                ),
              ),
            );
          },
          child: const Text('Open AR Model'),
        ),
      ),
    );
  }
}
