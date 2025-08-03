import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:srms/app/presentation/routes/app_routes.dart';

/// Simple login page for testing
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.school,
                size: 80,
                color: Colors.blue,
              ),
              const SizedBox(height: 24),
              const Text(
                'SRMS',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'School Resource Management System',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () {
                  // For now, just navigate to menu
                  Get.offAllNamed<void>(AppRoutes.menu);
                },
                child: const Text('Enter as Guest'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
