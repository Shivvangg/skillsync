import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:skillsync/core/data/exceptions/app_exceptions.dart';
import 'package:skillsync/core/network/base_api_services.dart';
import 'package:skillsync/feature/splash/services/session_controller.dart';

class NetworkServicesApi implements BaseApiServices {
  final SessionController _sessionController;

  NetworkServicesApi(this._sessionController);

  // Get headers with authentication token
  Future<Map<String, String>> _getHeaders() async {
    final headers = <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    };

    try {
      // Add auth token if available
      final token = await _sessionController.getToken();
      if (token != null && token.isNotEmpty) {
        if (kDebugMode) {
          print('Adding Authorization token to headers');
        }
        headers['Authorization'] = 'Bearer $token';
      } else {
        if (kDebugMode) {
          print('No authentication token available');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error getting auth token: $e');
      }
    }

    if (kDebugMode) {
      print('Request headers: $headers');
    }
    return headers;
  }

  @override
  Future<dynamic> getApi(String url) async {
    if (kDebugMode) {
      print('GET Request: $url');
    }
    dynamic jsonResponse;
    try {
      final headers = await _getHeaders();
      if (kDebugMode) {
        print('Headers: $headers');
      }
      
      final response = await http
          .get(
            Uri.parse(url),
            headers: headers,
          )
          .timeout(const Duration(seconds: 30));
          
      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
      
      jsonResponse = returnResponse(response);
    } on SocketException {
      throw NoInternetException('');
    } on TimeoutException {
      throw TimeoutException('Time out try again');
    }
    return jsonResponse;
  }

  @override
  Future<dynamic> postApi(String url, data) async {
    dynamic jsonResponse;
    if (kDebugMode) {
      print('POST Request: $url');
      print('Request body: $data');
    }
    
    try {
      final headers = await _getHeaders();
      if (kDebugMode) {
        print('Headers: $headers');
      }
      
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: data is String ? data : jsonEncode(data),
      ).timeout(const Duration(seconds: 30));
      
      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
      
      jsonResponse = returnResponse(response);
    } on SocketException {
      throw NoInternetException('No internet connection');
    } on TimeoutException {
      throw TimeoutException('Request timed out. Please try again.');
    } catch (e) {
      throw FetchDataException('Failed to process request: $e');
    }
    return jsonResponse;
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic jsonResponse = jsonDecode(response.body);
        return jsonResponse;
      case 201:
        dynamic jsonResponse = jsonDecode(response.body);
        return jsonResponse;
      case 400:
        dynamic jsonResponse = jsonDecode(response.body);
        return jsonResponse;
      case 500:
        throw FetchDataException(
          'Error communicating with server ${response.statusCode}',
        );
      case 401:
        throw UnauthorizedException(
          'You do not have permission to access this ${response.statusCode}',
        );
    }
  }
  
  @override
  Future<dynamic> putApi(String url, dynamic data) async {
    if (kDebugMode) {
      print('PUT Request: $url');
      print('Request body: $data');
    }
    
    try {
      final headers = await _getHeaders();
      if (kDebugMode) {
        print('Headers: $headers');
      }
      
      final response = await http.put(
        Uri.parse(url),
        headers: headers,
        body: data is String ? data : jsonEncode(data),
      ).timeout(const Duration(seconds: 30));
      
      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
      
      return returnResponse(response);
    } on SocketException {
      throw NoInternetException('No internet connection');
    } on TimeoutException {
      throw TimeoutException('Request timed out. Please try again.');
    } catch (e) {
      if (kDebugMode) {
        print('Error in PUT $url: $e');
      }
      throw FetchDataException('Failed to process request: $e');
    }
  }
}