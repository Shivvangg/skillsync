import 'package:skillsync/feature/home/domain/entities/home_project_preview_entity.dart';

class HomeProjectPreviewModel extends HomeProjectPreviewEntity {
  const HomeProjectPreviewModel({
    required super.id,
    required super.title,
    super.description,
    super.status = 'active',
    required super.ownerId,
  });

  factory HomeProjectPreviewModel.fromJson(Map<String, dynamic> json) {
    return HomeProjectPreviewModel(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      status: json['status']?.toString().toLowerCase() ?? 'active',
      ownerId: json['ownerId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      if (description != null) 'description': description,
      'status': status,
      'ownerId': ownerId,
    };
  }

  @override
  HomeProjectPreviewModel copyWith({
    String? id,
    String? title,
    String? description,
    String? status,
    String? ownerId,
  }) {
    return HomeProjectPreviewModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      ownerId: ownerId ?? this.ownerId,
    );
  }
}
