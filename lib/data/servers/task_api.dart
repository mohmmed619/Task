import 'dart:convert';

import 'package:app/core/constants/api/api_constants.dart';
import 'package:app/core/constants/request_timeout.dart';
import 'package:app/data/models/task.dart';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
}

class TaskApi {
  Future<List<Task>> getTasks() async {
    final response = await http
        .get(Uri.parse(ApiConstants.tasksUrl))
        .timeout(RequestTimeout.duration);

    if (response.statusCode != 200) {
      throw ApiException('Server error (${response.statusCode})');
    }

    final todos = jsonDecode(response.body)['todos'] as List;
    return todos.map((todoJson) => Task.fromJson(todoJson)).toList();
  }

  Future<void> addTask(String title) async {
    final response = await http
        .post(
          Uri.parse('${ApiConstants.tasksUrl}/add'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'todo': title, 'completed': false, 'userId': 1}),
        )
        .timeout(RequestTimeout.duration);

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw ApiException('Could not add task (${response.statusCode})');
    }
  }

  Future<void> updateTask(int id, bool completed) async {
    final response = await http
        .put(
          Uri.parse('${ApiConstants.tasksUrl}/$id'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'completed': completed}),
        )
        .timeout(RequestTimeout.duration);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException('Could not update task (${response.statusCode})');
    }
  }

  Future<void> deleteTask(int id) async {
    final response = await http
        .delete(Uri.parse('${ApiConstants.tasksUrl}/$id'))
        .timeout(RequestTimeout.duration);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException('Could not delete task (${response.statusCode})');
    }
  }
}
