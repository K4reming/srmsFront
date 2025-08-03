import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:srms/app/presentation/routes/app_routes.dart';

/// Main dashboard page
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO: Implement logout
              Get.offAllNamed<void>(AppRoutes.login);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildDashboardCard(
              context,
              'Menu Items',
              Icons.restaurant_menu,
              Colors.blue,
              () => Get.toNamed<void>(AppRoutes.menu),
            ),
            _buildDashboardCard(
              context,
              'Courses',
              Icons.book,
              Colors.green,
              () {
                // TODO: Navigate to courses
              },
            ),
            _buildDashboardCard(
              context,
              'Students',
              Icons.people,
              Colors.orange,
              () {
                // TODO: Navigate to students
              },
            ),
            _buildDashboardCard(
              context,
              'Grades',
              Icons.grade,
              Colors.purple,
              () {
                // TODO: Navigate to grades
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: color,
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
