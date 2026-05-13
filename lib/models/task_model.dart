import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {

  final String taskId;
  final String title;
  final String description;
  final DateTime createdAt;
  final bool isCompleted;

  TaskModel({
    required this.taskId,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.isCompleted,
  });

  Map<String, dynamic> toMap() {
    return {
      'taskId': taskId,
      'title': title,
      'description': description,
      'createdAt': createdAt,
      'isCompleted': isCompleted,
    };
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      taskId: map['taskId'],
      title: map['title'],
      description: map['description'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      isCompleted: map['isCompleted'],
    );
  }
}