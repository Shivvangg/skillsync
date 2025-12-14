import 'package:skillsync/feature/home/domain/entities/home_task_preview_entity.dart';

class HomeTaskPreviewModel extends HomeTaskPreviewEntity {
  const HomeTaskPreviewModel({
    required super.id,
    required super.title,
    required super.projectId,
    required super.projectTitle,
    super.status = 'pending',
    super.dueDate,
  });

  factory HomeTaskPreviewModel.fromJson(Map<String, dynamic> json) {
    return HomeTaskPreviewModel(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      projectId: json['projectId'] ?? '',
      projectTitle: json['projectTitle'] ?? '',
      status: json['status']?.toString().toLowerCase() ?? 'pending',
      dueDate: json['dueDate'] != null ? DateTime.tryParse(json['dueDate']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'projectId': projectId,
      'projectTitle': projectTitle,
      'status': status,
      if (dueDate != null) 'dueDate': dueDate!.toIso8601String(),
    };
  }

  @override
  HomeTaskPreviewModel copyWith({
    String? id,
    String? title,
    String? projectId,
    String? projectTitle,
    String? status,
    DateTime? dueDate,
  }) {
    return HomeTaskPreviewModel(
      id: id ?? this.id,
      title: title ?? this.title,
      projectId: projectId ?? this.projectId,
      projectTitle: projectTitle ?? this.projectTitle,
      status: status ?? this.status,
      dueDate: dueDate ?? this.dueDate,
    );
  }
}
