import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visora/services/authservice.dart';
import '../student/student_dashboard.dart';
import '../teacher/teacher_dashboard.dart';
import '../admin/admin_dashboard.dart';

class LoginPage extends StatefulWidget {
  final String defaultRole;
  const LoginPage({super.key, required this.defaultRole});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _isLoading = false;
  String _role = '';

  @override
  void initState() {
    super.initState();
    _role = widget.defaultRole;
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Login (${_role.toUpperCase()})')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
          TextField(controller: _pass, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _isLoading? null : () async {
              setState(() => _isLoading = true);
              try {
                final user = await auth.signIn(_email.text.trim(), _pass.text.trim());
                if (user != null) {
                  final role = await auth.getRole(user.uid);
                  _navigateToRole(role);
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed: $e')));
              } finally {
                setState(() => _isLoading = false);
              }
            },
            child: _isLoading ? const CircularProgressIndicator() : const Text('Login'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _isLoading? null : () async {
              setState(() => _isLoading = true);
              try {
                final user = await auth.signUp(_email.text.trim(), _pass.text.trim(), _role, 'Demo User');
                if (user != null) _navigateToRole(_role);
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Sign up failed: $e')));
              } finally {
                setState(() => _isLoading = false);
              }
            },
            child: const Text('Sign up (demo)'),
          )
        ]),
      ),
    );
  }

  void _navigateToRole(String role) {
    Widget page = const StudentDashboard();
    if (role == 'teacher') page = const TeacherDashboard();
    if (role == 'admin') page = const AdminDashboard();
    Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => page)
    );
  }
}
