import 'package:dio/dio.dart';
import '../../core/remote/api_constants.dart';
import '../models/user_model.dart';

class UserService {
  final Dio _dio = Dio();

  UserService() {
    _dio.options.baseUrl = ApiConstants.baseUrl;
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        responseBody: true,
        requestBody: true,
        error: true,
      ),
    );
  }

  /// Get current user profile data
  /// In a real app, this would typically use authentication tokens
  /// For now, we'll simulate getting the current user
  Future<UserModel> getCurrentUser() async {
    try {
      // In a real app, you would use the user's ID or token to get their profile
      // For demonstration, we'll get the first user from the API
      final response = await _dio.get(ApiConstants.users);
      final List<dynamic> users = response.data;

      if (users.isNotEmpty) {
        // Return the first user as the current user
        // In a real app, you'd filter by the authenticated user's ID
        return UserModel.fromJson(users.first);
      } else {
        throw Exception('No users found');
      }
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to fetch user profile");
    }
  }

  /// Get user by email
  Future<UserModel> getUserByEmail(String email) async {
    try {
      final response = await _dio.get(ApiConstants.users);
      final List<dynamic> users = response.data;

      for (var userData in users) {
        if (userData['userEmail'] == email) {
          return UserModel.fromJson(userData);
        }
      }

      throw Exception('User not found');
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to fetch user");
    }
  }

  /// Update user profile
  Future<UserModel> updateUserProfile(UserModel user) async {
    try {
      // In a real app, you would PUT to update the user
      // For now, we'll just return the updated user model
      final response = await _dio.put(
        '${ApiConstants.users}/${user.usercode}',
        data: user.toJson(),
      );

      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to update user profile");
    }
  }

  /// Get user by user code
  Future<UserModel> getUserByCode(String userCode) async {
    try {
      final response = await _dio.get('${ApiConstants.users}/$userCode');
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to fetch user");
    }
  }
}
