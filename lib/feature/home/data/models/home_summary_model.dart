import 'package:skillsync/feature/home/domain/entities/home_summary_entity.dart';
import 'package:skillsync/feature/home/data/models/home_project_preview_model.dart';
import 'package:skillsync/feature/home/data/models/home_task_preview_model.dart';

class HomeSummaryModel extends HomeSummaryEntity {
  final List<HomeProjectPreviewModel> recentProjects;
  final List<HomeTaskPreviewModel> pendingTasks;

  const HomeSummaryModel({
    required super.userId,
    required super.userName,
    required super.userEmail,
    super.userAvatarUrl,
    super.userStatus = 'active',
    super.pendingTasksCount = 0,
    super.pendingJoinRequestsCount = 0,
    super.activeProjectsCount = 0,
    this.recentProjects = const [],
    this.pendingTasks = const [],
  });

  factory HomeSummaryModel.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>? ?? {};
    final projects = (json['projects'] as List<dynamic>? ?? [])
        .map((p) => HomeProjectPreviewModel.fromJson(p as Map<String, dynamic>))
        .toList();
    
    final tasks = (json['tasks'] as List<dynamic>? ?? [])
        .map((t) => HomeTaskPreviewModel.fromJson(t as Map<String, dynamic>))
        .toList();

    return HomeSummaryModel(
      userId: user['_id'] ?? user['id'] ?? '',
      userName: user['name'] ?? '',
      userEmail: user['email'] ?? '',
      userAvatarUrl: user['avatarUrl'],
      userStatus: user['status']?.toString().toLowerCase() ?? 'active',
      pendingTasksCount: (json['tasks'] as List<dynamic>?)?.length ?? 0,
      pendingJoinRequestsCount: (json['pendingJoinRequestsCount'] as int?) ?? 0,
      activeProjectsCount: (json['projects'] as List<dynamic>?)?.length ?? 0,
      recentProjects: projects,
      pendingTasks: tasks,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': {
        'id': userId,
        'name': userName,
        'email': userEmail,
        'avatarUrl': userAvatarUrl,
        'status': userStatus,
      },
      'projects': recentProjects.map((p) => p.toJson()).toList(),
      'tasks': pendingTasks.map((t) => t.toJson()).toList(),
      'pendingJoinRequestsCount': pendingJoinRequestsCount,
    };
  }

  @override
  HomeSummaryModel copyWith({
    String? userId,
    String? userName,
    String? userEmail,
    String? userAvatarUrl,
    String? userStatus,
    int? pendingTasksCount,
    int? pendingJoinRequestsCount,
    int? activeProjectsCount,
    List<HomeProjectPreviewModel>? recentProjects,
    List<HomeTaskPreviewModel>? pendingTasks,
  }) {
    return HomeSummaryModel(
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      userAvatarUrl: userAvatarUrl ?? this.userAvatarUrl,
      userStatus: userStatus ?? this.userStatus,
      pendingTasksCount: pendingTasksCount ?? this.pendingTasksCount,
      pendingJoinRequestsCount:
          pendingJoinRequestsCount ?? this.pendingJoinRequestsCount,
      activeProjectsCount: activeProjectsCount ?? this.activeProjectsCount,
      recentProjects: recentProjects ?? this.recentProjects,
      pendingTasks: pendingTasks ?? this.pendingTasks,
    );
  }
}
