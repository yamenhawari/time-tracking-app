import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:collection/collection.dart';
import '../models/time_models.dart';

class TimeEntryProvider with ChangeNotifier {
  List<TimeEntry> _entries = [];
  List<Project> _projects = [];
  List<Task> _tasks = [];

  List<TimeEntry> get entries => [..._entries];
  List<Project> get projects => [..._projects];
  List<Task> get tasks => [..._tasks];

  bool _isInit = false;

  Future<void> initData() async {
    if (_isInit) return;

    await Future.delayed(Duration.zero);

    final storedProjects = localStorage.getItem('projects');
    if (storedProjects != null) {
      final List<dynamic> decoded = json.decode(storedProjects);
      _projects = decoded.map((item) => Project.fromJson(item)).toList();
    } else {
      _projects = [
        Project(name: 'Mobile App'),
        Project(name: 'Website Redesign'),
        Project(name: 'Backend API'),
      ];
      _saveData();
    }

    final storedTasks = localStorage.getItem('tasks');
    if (storedTasks != null) {
      final List<dynamic> decoded = json.decode(storedTasks);
      _tasks = decoded.map((item) => Task.fromJson(item)).toList();
    } else {
      _tasks = [
        Task(name: 'Development'),
        Task(name: 'Debugging'),
        Task(name: 'Meeting'),
      ];
      _saveData();
    }

    final storedEntries = localStorage.getItem('entries');
    if (storedEntries != null) {
      final List<dynamic> decoded = json.decode(storedEntries);
      _entries = decoded.map((item) => TimeEntry.fromJson(item)).toList();
    }

    _isInit = true;

    Future.microtask(() => notifyListeners());
  }

  void addEntry(TimeEntry entry) {
    _entries.insert(0, entry);
    _saveData();
    notifyListeners();
  }

  void deleteEntry(String id) {
    _entries.removeWhere((item) => item.id == id);
    _saveData();
    notifyListeners();
  }

  Map<String, List<TimeEntry>> get entriesByProject {
    return groupBy(_entries, (entry) => entry.projectName);
  }

  void addProject(String name) {
    _projects.add(Project(name: name));
    _saveData();
    notifyListeners();
  }

  void deleteProject(String id) {
    _projects.removeWhere((p) => p.id == id);
    _saveData();
    notifyListeners();
  }

  void addTask(String name) {
    _tasks.add(Task(name: name));
    _saveData();
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _saveData();
    notifyListeners();
  }

  void _saveData() {
    localStorage.setItem(
      'projects',
      json.encode(_projects.map((e) => e.toJson()).toList()),
    );
    localStorage.setItem(
      'tasks',
      json.encode(_tasks.map((e) => e.toJson()).toList()),
    );
    localStorage.setItem(
      'entries',
      json.encode(_entries.map((e) => e.toJson()).toList()),
    );
  }
}
