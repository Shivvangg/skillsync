import 'package:flutter/foundation.dart';
import 'package:skillsync/core/network/base_api_services.dart';
import 'package:skillsync/feature/home/data/models/home_project_preview_model.dart';
import 'package:skillsync/feature/home/data/models/home_task_preview_model.dart';

// Base URL for API endpoints
const String _baseUrl = 'http://localhost:5000'; // Update with your actual API URL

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
      if (kDebugMode) {
        print('Fetching user profile from: ${_baseUrl}/api/users/profile');
      }
      final response = await _apiServices.getApi('$_baseUrl/api/users/profile');
      if (kDebugMode) {
        print('User profile response: $response');
      }
      return response['user'] as Map<String, dynamic>;
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching user profile: $e');
      }
      throw Exception('Failed to load user profile: $e');
    }
  }

  @override
  Future<List<HomeProjectPreviewModel>> getUserProjects() async {
    try {
      if (kDebugMode) {
        print('Fetching user projects from: ${_baseUrl}/api/projects/mine');
      }
      final response = await _apiServices.getApi('$_baseUrl/api/projects/mine');
      if (kDebugMode) {
        print('User projects response: $response');
      }
      final projects = response['projects'] as List;
      return projects
          .map((project) => HomeProjectPreviewModel.fromJson(project as Map<String, dynamic>))
          .toList();
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching user projects: $e');
      }
      throw Exception('Failed to load user projects: $e');
    }
  }

  @override
  Future<List<HomeTaskPreviewModel>> getUserPendingTasks() async {
    try {
      final url = '$_baseUrl/api/tasks/my?limit=3&status=pending';
      if (kDebugMode) {
        print('Fetching pending tasks from: $url');
      }
      final response = await _apiServices.getApi(url);
      if (kDebugMode) {
        print('Pending tasks response: $response');
      }
      final tasks = response['tasks'] as List;
      return tasks
          .map((task) => HomeTaskPreviewModel.fromJson(task as Map<String, dynamic>))
          .toList();
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching pending tasks: $e');
      }
      throw Exception('Failed to load pending tasks: $e');
    }
  }

  @override
  Future<int> getPendingJoinRequestsCount() async {
    try {
      final url = '$_baseUrl/api/join-requests/summary';
      if (kDebugMode) {
        print('Fetching pending join requests from: $url');
      }
      final response = await _apiServices.getApi(url);
      if (kDebugMode) {
        print('Pending join requests response: $response');
      }
      return (response['pendingJoinRequestsCount'] as int?) ?? 0;
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching pending join requests: $e');
      }
      // Return 0 as a safe default if the endpoint fails
      return 0;
    }
  }
  
  @override
  Future<void> updateUserAvailability(String availability) async {
    try {
      final url = '$_baseUrl/api/users/profile';
      if (kDebugMode) {
        print('Updating user availability at: $url');
        print('Payload: {"availability": "$availability"}');
      }
      await _apiServices.putApi(
        url,
        {'availability': availability},
      );
      if (kDebugMode) {
        print('Successfully updated user availability');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error updating availability: $e');
      }
      throw Exception('Failed to update availability: $e');
    }
  }
}
