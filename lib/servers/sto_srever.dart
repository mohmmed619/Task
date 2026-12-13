import 'dart:convert';

import 'package:app/core/constants/constans_api.dart';
import 'package:app/core/constants/constans_timeout.dart';
import 'package:app/model/task_model.dart';
import 'package:http/http.dart' as http;

class ServerException implements Exception {
  final String message;
  ServerException(this.message);
}

class StoServer {
  Future<List<TaskModel>> getTasks() async {
    final res = await http
        .get(Uri.parse(ConstansApi.url))
        .timeout(ConstansTimeout.timeout);

    if (res.statusCode != 200) {
      throw ServerException('Server error (${res.statusCode})');
    }

    final data = jsonDecode(res.body)['todos'] as List;
    return data.map((e) => TaskModel.fromJson(e)).toList();
  }

  Future<void> addTask(String title) async {
    final res = await http
        .post(
          Uri.parse('${ConstansApi.url}/add'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'todo': title, 'completed': false, 'userId': 1}),
        )
        .timeout(ConstansTimeout.timeout);

    if (res.statusCode != 200 && res.statusCode != 201) {
      throw ServerException('Could not add task (${res.statusCode})');
    }
  }

  Future<void> updateTask(int id, bool completed) async {
    final res = await http
        .put(
          Uri.parse('${ConstansApi.url}/$id'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'completed': completed}),
        )
        .timeout(ConstansTimeout.timeout);

    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw ServerException('Could not update task (${res.statusCode})');
    }
  }

  Future<void> deleteTask(int id) async {
    final res = await http
        .delete(Uri.parse('${ConstansApi.url}/$id'))
        .timeout(ConstansTimeout.timeout);

    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw ServerException('Could not delete task (${res.statusCode})');
    }
  }
}
