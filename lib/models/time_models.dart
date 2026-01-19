import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Project {
  final String id;
  final String name;

  Project({String? id, required this.name}) : id = id ?? uuid.v4();

  Map<String, dynamic> toJson() => {'id': id, 'name': name};

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(id: json['id'], name: json['name']);
  }
}

class Task {
  final String id;
  final String name;

  Task({String? id, required this.name}) : id = id ?? uuid.v4();

  Map<String, dynamic> toJson() => {'id': id, 'name': name};

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(id: json['id'], name: json['name']);
  }
}

class TimeEntry {
  final String id;
  final String projectId;
  final String taskId;
  final String projectName;
  final String taskName;
  final double totalTime;
  final DateTime date;
  final String notes;

  TimeEntry({
    String? id,
    required this.projectId,
    required this.taskId,
    required this.projectName,
    required this.taskName,
    required this.totalTime,
    required this.date,
    required this.notes,
  }) : id = id ?? uuid.v4();

  Map<String, dynamic> toJson() => {
    'id': id,
    'projectId': projectId,
    'taskId': taskId,
    'projectName': projectName,
    'taskName': taskName,
    'totalTime': totalTime,
    'date': date.toIso8601String(),
    'notes': notes,
  };

  factory TimeEntry.fromJson(Map<String, dynamic> json) {
    return TimeEntry(
      id: json['id'],
      projectId: json['projectId'],
      taskId: json['taskId'],
      projectName: json['projectName'] ?? 'Unknown',
      taskName: json['taskName'] ?? 'Unknown',
      totalTime: (json['totalTime'] as num).toDouble(),
      date: DateTime.parse(json['date']),
      notes: json['notes'] ?? '',
    );
  }
}
