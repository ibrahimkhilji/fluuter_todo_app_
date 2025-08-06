import 'package:flutter/material.dart';

class Task {
  String id;
  String title;
  String description;
  DateTime date;
  TimeOfDay time;
  Priority priority;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.priority,
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.millisecondsSinceEpoch,
      'time': '${time.hour}:${time.minute}',
      'priority': priority.toString(),
      'isCompleted': isCompleted,
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    final timeParts = json['time'].split(':');
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      date: DateTime.fromMillisecondsSinceEpoch(json['date']),
      time: TimeOfDay(
        hour: int.parse(timeParts[0]),
        minute: int.parse(timeParts[1]),
      ),
      priority: Priority.values.firstWhere(
        (e) => e.toString() == json['priority'],
      ),
      isCompleted: json['isCompleted'] ?? false,
    );
  }
}

enum Priority { low, medium, high }
