import 'dart:convert';

import 'package:app/data/models/task.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskCache {
  static const _cacheKey = 'cached_tasks';

  Future<List<Task>?> readTasks() async {
    final preferences = await SharedPreferences.getInstance();
    final cachedJson = preferences.getString(_cacheKey);
    if (cachedJson == null) return null;

    final decoded = jsonDecode(cachedJson);
    if (decoded is! List) {
      throw const FormatException('Cached tasks must be a JSON list');
    }

    return decoded.map((item) {
      if (item is! Map) {
        throw const FormatException('Cached task must be a JSON object');
      }
      return Task.fromJson(Map<String, dynamic>.from(item));
    }).toList();
  }

  Future<void> saveTasks(List<Task> tasks) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(
      _cacheKey,
      jsonEncode(tasks.map((task) => task.toJson()).toList()),
    );

    if (!saved) {
      throw StateError('Could not save tasks to local storage');
    }
  }
}
