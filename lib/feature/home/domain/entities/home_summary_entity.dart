import 'package:equatable/equatable.dart';

class HomeSummaryEntity extends Equatable {
  final String userId;
  final String userName;
  final String userEmail;
  final String? userAvatarUrl;
  final String userStatus;
  final int pendingTasksCount;
  final int pendingJoinRequestsCount;
  final int activeProjectsCount;

  const HomeSummaryEntity({
    required this.userId,
    required this.userName,
    required this.userEmail,
    this.userAvatarUrl,
    this.userStatus = 'active',
    this.pendingTasksCount = 0,
    this.pendingJoinRequestsCount = 0,
    this.activeProjectsCount = 0,
  });

  @override
  List<Object?> get props => [
        userId,
        userName,
        userEmail,
        userAvatarUrl,
        userStatus,
        pendingTasksCount,
        pendingJoinRequestsCount,
        activeProjectsCount,
      ];

  @override
  bool get stringify => true;
}
