import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/time_entry_provider.dart';

class ProjectManagementScreen extends StatelessWidget {
  static const routeName = '/projects';
  final _controller = TextEditingController();

  ProjectManagementScreen({super.key});

  void _showAddDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add New Project'),
        content: TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'Project Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_controller.text.isNotEmpty) {
                Provider.of<TimeEntryProvider>(
                  context,
                  listen: false,
                ).addProject(_controller.text);
                _controller.clear();
                Navigator.pop(ctx);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final projects = Provider.of<TimeEntryProvider>(context).projects;
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Projects')),
      body: ListView.separated(
        itemCount: projects.length,
        separatorBuilder: (ctx, i) => const Divider(),
        itemBuilder: (ctx, i) => ListTile(
          title: Text(projects[i].name),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => Provider.of<TimeEntryProvider>(
              context,
              listen: false,
            ).deleteProject(projects[i].id),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
