import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/time_entry_provider.dart';

class TaskManagementScreen extends StatelessWidget {
  static const routeName = '/tasks';
  final _controller = TextEditingController();

  TaskManagementScreen({super.key});

  void _showAddDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add New Task'),
        content: TextField(
          controller: _controller,
          decoration: const InputDecoration(labelText: 'Task Name'),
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
                ).addTask(_controller.text);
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
    final tasks = Provider.of<TimeEntryProvider>(context).tasks;
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Tasks')),
      body: ListView.separated(
        itemCount: tasks.length,
        separatorBuilder: (ctx, i) => const Divider(),
        itemBuilder: (ctx, i) => ListTile(
          title: Text(tasks[i].name),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => Provider.of<TimeEntryProvider>(
              context,
              listen: false,
            ).deleteTask(tasks[i].id),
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
