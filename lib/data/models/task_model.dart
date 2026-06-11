import 'package:task/domain/entity/task.dart';

class TaskModel extends TaskEntity {
  TaskModel({
    required super.id,
    required super.title,
    required super.tag,
    required super.createdAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: int.parse(json["id"]),
      title: json["title"],
      tag: json["tag"],
      createdAt: DateTime.parse(json["createdAt"]),
    );
  }
  Map<String, dynamic> toJson() {
    return {"id": id, "title": title, "tag": tag, "createdAt": createdAt.toIso8601String()};
  }

  // Map<String, dynamic> toJson() {
  //   return {"id": id, "title": title, "tag": tag, "createdAt": createdAt};
  // }

  @override
  String toString() {
    return "TaskModel(id: $id, title: $title, tag: $tag, createdAt: $createdAt)";
  }
}
