import 'package:app/data/local/task_cache.dart';
import 'package:app/data/models/task.dart';
import 'package:app/data/repositories/task_repository.dart';
import 'package:app/data/servers/task_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeTaskApi extends TaskApi {
  _FakeTaskApi(this._getTasks);

  final Future<List<Task>> Function() _getTasks;

  @override
  Future<List<Task>> getTasks() => _getTasks();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('refreshes cached tasks and falls back to cache when offline', () async {
    SharedPreferences.setMockInitialValues({});
    final cache = TaskCache();
    final oldTask = Task(id: 1, title: 'Old task');
    await cache.saveTasks([oldTask]);

    final freshTask = Task(id: 2, title: 'Fresh task', isCompleted: true);
    final onlineRepository = TaskRepository(
      _FakeTaskApi(() async => [freshTask]),
      cache: cache,
    );

    expect((await onlineRepository.getTasks()).single.title, 'Fresh task');

    final offlineRepository = TaskRepository(
      _FakeTaskApi(() => Future<List<Task>>.error(ApiException('offline'))),
      cache: cache,
    );

    final tasks = await offlineRepository.getTasks();
    expect(tasks.single.id, freshTask.id);
    expect(tasks.single.title, freshTask.title);
    expect(tasks.single.isCompleted, isTrue);
  });

  test('rethrows API failure when no cached tasks exist', () async {
    SharedPreferences.setMockInitialValues({});
    final repository = TaskRepository(
      _FakeTaskApi(() => Future<List<Task>>.error(ApiException('offline'))),
    );

    await expectLater(repository.getTasks(), throwsA(isA<ApiException>()));
  });
}
