import 'package:flutter/material.dart';
import '../screens/project_management_screen.dart';
import '../screens/task_management_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4F46E5), Color(0xFF818CF8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 30,
                  child: Icon(Icons.person, size: 35, color: Color(0xFF4F46E5)),
                ),
                SizedBox(height: 15),
                Text(
                  'Welcome Back',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                Text(
                  'Time Tracker',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: const Icon(Icons.dashboard_outlined),
            title: const Text('Dashboard'),
            onTap: () => Navigator.of(context).pushReplacementNamed('/'),
          ),
          const Divider(indent: 20, endIndent: 20),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'MANAGEMENT',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.folder_open_outlined),
            title: const Text('Projects'),
            trailing: const Icon(Icons.chevron_right, size: 16),
            onTap: () {
              Navigator.pop(context);
              Navigator.of(
                context,
              ).pushNamed(ProjectManagementScreen.routeName);
            },
          ),
          ListTile(
            leading: const Icon(Icons.task_alt_outlined),
            title: const Text('Tasks'),
            trailing: const Icon(Icons.chevron_right, size: 16),
            onTap: () {
              Navigator.pop(context);
              Navigator.of(context).pushNamed(TaskManagementScreen.routeName);
            },
          ),
        ],
      ),
    );
  }
}
