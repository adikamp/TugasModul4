class TaskDto {
  final int? id;
  final String title;
  final String? description;
  final bool isCompleted;

  TaskDto({this.id, required this.title, this.description, this.isCompleted = false});

  factory TaskDto.fromJson(Map<String, dynamic> json) => TaskDto(
        id: json['id'] as int?,
        title: json['title'] as String,
        description: json['description'] as String?,
        isCompleted: (json['isCompleted'] is int)
            ? (json['isCompleted'] as int) == 1
            : (json['isCompleted'] as bool? ?? false),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'isCompleted': isCompleted,
      };
}
