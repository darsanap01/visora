import 'package:flutter/material.dart';
import 'package:visora/screen/auth/loginpage.dart';
import 'student/student_dashboard.dart';
import 'teacher/teacher_dashboard.dart';
import 'admin/admin_dashboard.dart';

class RoleSelector extends StatelessWidget {
  const RoleSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visora Role Selection')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const LoginPage(defaultRole: 'student'))),
              child: const Text('Login as Student'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const LoginPage(defaultRole: 'teacher'))),
              child: const Text('Login as Teacher'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) =>  LoginPage(defaultRole: 'admin'))),
              child: const Text('Login as Admin'),
            ),
          ],
        ),
      ),
    );
  }
}
