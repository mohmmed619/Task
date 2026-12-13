class TaskModel {
  final int id;
  final String title;
  final bool isCompleted;

  TaskModel({required this.id, required this.title, this.isCompleted = false});

  factory TaskModel.fromJson(Map<String, dynamic> json) => TaskModel(
    id: json['id'],
    title: json['todo'],
    isCompleted: json['completed'],
  );

  TaskModel copyWith({int? id, String? title, bool? isCompleted}) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
