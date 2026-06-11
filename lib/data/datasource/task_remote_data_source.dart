import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:task/core/error/exception.dart';
import 'package:task/core/network/api_constance.dart';
import 'package:task/data/datasource/base_task_remote_datasource.dart';
import 'package:task/data/models/task_model.dart';

class TaskRemoteDataSource implements BaseTaskRemoteDataSource {
  const TaskRemoteDataSource(this.client);
  final http.Client client;

  @override
  Future<void> createTasks({
    required String title,
    required String tag,
    required DateTime createdAt,
  }) async {
    String createdAtString = createdAt.toIso8601String();
    final response = await client.post(
      Uri.parse(ApiConstance.createTaskPath),
      body: {"title": title, "tag": tag, "createdAt": createdAtString},
    );
    if (response.statusCode >= 300) {
      throw ServerException(response.statusCode, response.body);
    }
  }

  @override
  Future<List<TaskModel>> fetchAllTasks() async {
    final response = await client.get(Uri.parse(ApiConstance.fetchAllTasks));

    final responsebody = jsonDecode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return List<TaskModel>.from((responsebody as List).map((x) => TaskModel.fromJson(x)));
    } else {
      throw ServerException(response.statusCode, response.body);
    }
  }
}
