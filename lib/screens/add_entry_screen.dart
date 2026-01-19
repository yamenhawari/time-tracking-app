import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/time_entry_provider.dart';
import '../models/time_models.dart';

class AddEntryScreen extends StatefulWidget {
  static const routeName = '/add-entry';
  const AddEntryScreen({super.key});

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  final _formKey = GlobalKey<FormState>();

  Project? _selectedProject;
  Task? _selectedTask;
  double? _totalTime;
  DateTime _selectedDate = DateTime.now();
  final _notesController = TextEditingController();

  void _submitData() {
    if (_formKey.currentState!.validate() &&
        _selectedProject != null &&
        _selectedTask != null) {
      _formKey.currentState!.save();

      final newEntry = TimeEntry(
        projectId: _selectedProject!.id,
        taskId: _selectedTask!.id,
        projectName: _selectedProject!.name,
        taskName: _selectedTask!.name,
        totalTime: _totalTime!,
        date: _selectedDate,
        notes: _notesController.text,
      );

      Provider.of<TimeEntryProvider>(context, listen: false).addEntry(newEntry);
      Navigator.of(context).pop();
    }
  }

  void _presentDatePicker() {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).colorScheme.primary,
            ),
          ),
          child: child!,
        );
      },
    ).then((pickedDate) {
      if (pickedDate == null) return;
      setState(() {
        _selectedDate = pickedDate;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('New Entry')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<Project>(
                  decoration: const InputDecoration(
                    labelText: 'Project',
                    prefixIcon: Icon(Icons.folder_outlined),
                  ),
                  items: provider.projects.map((proj) {
                    return DropdownMenuItem(
                      value: proj,
                      child: Text(proj.name),
                    );
                  }).toList(),
                  onChanged: (val) => setState(() => _selectedProject = val),
                  validator: (value) => value == null ? 'Required' : null,
                ),
                const SizedBox(height: 20),

                DropdownButtonFormField<Task>(
                  decoration: const InputDecoration(
                    labelText: 'Task',
                    prefixIcon: Icon(Icons.check_circle_outline),
                  ),
                  items: provider.tasks.map((task) {
                    return DropdownMenuItem(
                      value: task,
                      child: Text(task.name),
                    );
                  }).toList(),
                  onChanged: (val) => setState(() => _selectedTask = val),
                  validator: (value) => value == null ? 'Required' : null,
                ),
                const SizedBox(height: 20),

                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Duration (Hours)',
                    prefixIcon: Icon(Icons.timer_outlined),
                    suffixText: 'hrs',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Required';
                    if (double.tryParse(value) == null) return 'Invalid number';
                    return null;
                  },
                  onSaved: (value) => _totalTime = double.parse(value!),
                ),
                const SizedBox(height: 20),

                InkWell(
                  onTap: _presentDatePicker,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_today, color: Colors.grey),
                        const SizedBox(width: 12),
                        Text(
                          DateFormat('EEEE, d MMMM y').format(_selectedDate),
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _notesController,
                  decoration: const InputDecoration(
                    labelText: 'Notes',
                    prefixIcon: Icon(Icons.notes),
                    alignLabelWithHint: true,
                  ),
                  maxLines: 4,
                ),
                const SizedBox(height: 32),

                FilledButton.icon(
                  onPressed: _submitData,
                  icon: const Icon(Icons.save_alt),
                  label: const Text('Save Time Entry'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
