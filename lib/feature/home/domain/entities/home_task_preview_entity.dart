import 'package:equatable/equatable.dart';

class HomeTaskPreviewEntity extends Equatable {
  final String id;
  final String title;
  final String projectId;
  final String projectTitle;
  final String status;
  final DateTime? dueDate;

  const HomeTaskPreviewEntity({
    required this.id,
    required this.title,
    required this.projectId,
    required this.projectTitle,
    this.status = 'pending',
    this.dueDate,
  });

  @override
  List<Object?> get props => [id, title, projectId, projectTitle, status, dueDate];

  @override
  bool get stringify => true;
}
