import 'package:skillsync/core/network/base_api_services.dart';
import 'package:skillsync/feature/home/data/models/home_project_preview_model.dart';
import 'package:skillsync/feature/home/data/models/home_task_preview_model.dart';

abstract class HomeRemoteDataSource {
  Future<Map<String, dynamic>> getUserProfile();
  Future<List<HomeProjectPreviewModel>> getUserProjects();
  Future<List<HomeTaskPreviewModel>> getUserPendingTasks();
  Future<int> getPendingJoinRequestsCount();
  
  Future<void> updateUserAvailability(String availability);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final BaseApiServices _apiServices;

  HomeRemoteDataSourceImpl(this._apiServices);

  @override
  Future<Map<String, dynamic>> getUserProfile() async {
    try {
      final response = await _apiServices.getApi('/api/users/profile');
      return response['user'] as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to load user profile: $e');
    }
  }

  @override
  Future<List<HomeProjectPreviewModel>> getUserProjects() async {
    try {
      final response = await _apiServices.getApi('/api/projects/mine');
      final projects = response['projects'] as List;
      return projects
          .map((project) => HomeProjectPreviewModel.fromJson(project as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to load user projects: $e');
    }
  }

  @override
  Future<List<HomeTaskPreviewModel>> getUserPendingTasks() async {
    try {
      final response = await _apiServices.getApi(
        '/api/tasks/my?limit=3&status=pending',
      );
      final tasks = response['tasks'] as List;
      return tasks
          .map((task) => HomeTaskPreviewModel.fromJson(task as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to load pending tasks: $e');
    }
  }

  @override
  Future<int> getPendingJoinRequestsCount() async {
    try {
      final response = await _apiServices.getApi('/api/join-requests/summary');
      return (response['pendingJoinRequestsCount'] as int?) ?? 0;
    } catch (e) {
      // Return 0 as a safe default if the endpoint fails
      return 0;
    }
  }
  
  @override
  Future<void> updateUserAvailability(String availability) async {
    try {
      await _apiServices.putApi(
        '/api/users/profile',
        {'availability': availability},
      );
    } catch (e) {
      throw Exception('Failed to update availability: $e');
    }
  }
}
