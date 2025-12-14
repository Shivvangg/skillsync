import 'package:equatable/equatable.dart';

class HomeProjectPreviewEntity extends Equatable {
  final String id;
  final String title;
  final String? description;
  final String status;
  final String ownerId;

  const HomeProjectPreviewEntity({
    required this.id,
    required this.title,
    this.description,
    this.status = 'active',
    required this.ownerId,
  });

  @override
  List<Object?> get props => [id, title, description, status, ownerId];

  @override
  bool get stringify => true;

  HomeProjectPreviewEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? status,
    String? ownerId,
  }) {
    return HomeProjectPreviewEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      ownerId: ownerId ?? this.ownerId,
    );
  }
}
