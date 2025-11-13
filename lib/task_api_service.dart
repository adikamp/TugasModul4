import 'package:dio/dio.dart';
import 'task_api_model.dart';

class TaskApiService {
  final Dio _dio;
  final String baseUrl;

  TaskApiService(this._dio, {this.baseUrl = 'https://example.com/api/'});

  Future<TaskDto> createTask(TaskDto task) async {
    final resp = await _dio.post('$baseUrl/tasks', data: task.toJson());
    return TaskDto.fromJson(resp.data as Map<String, dynamic>);
  }

  Future<List<TaskDto>> getTasks() async {
    final resp = await _dio.get('$baseUrl/tasks');
    final list = resp.data as List<dynamic>;
    return list.map((e) => TaskDto.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<TaskDto> getTaskById(int id) async {
    final resp = await _dio.get('$baseUrl/tasks/$id');
    return TaskDto.fromJson(resp.data as Map<String, dynamic>);
  }

  Future<TaskDto> updateTask(int id, TaskDto task) async {
    final resp = await _dio.put('$baseUrl/tasks/$id', data: task.toJson());
    return TaskDto.fromJson(resp.data as Map<String, dynamic>);
  }

  Future<void> deleteTask(int id) async {
    await _dio.delete('$baseUrl/tasks/$id');
  }
}

