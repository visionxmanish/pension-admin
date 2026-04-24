import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pension_admin/constants/api_constants.dart';
import 'package:pension_admin/core/exception/network_exceptions.dart';
import 'package:pension_admin/features/dashboard/data/models/dashboard_model.dart';
import 'package:pension_admin/features/dashboard/data/models/user_list_model.dart';

abstract class DashboardRepo {
  Future<DashboardModel> getDashboardData();
  Future<List<UserListModel>> getAllUsers();
}

final dashboardRepoProvider = Provider<DashboardRepo>((ref) {
  return DashboardRepoImpl();
});

class DashboardRepoImpl implements DashboardRepo {
  final Dio _dio = Dio();

  @override
  Future<DashboardModel> getDashboardData() async {
    try {
      final response = await _dio.get(
        ApiConstants.baseUrl + ApiConstants.adminDashboard,
      );

      if (response.statusCode == 200) {
        return DashboardModel.fromJson(response.data);
      } else {
        throw Exception("Failed to load dashboard data");
      }
    } on NetworkExceptions catch (e) {
      print(e);
      throw Exception(e);
    } catch (e) {
      throw Exception("Something went wrong: $e");
    }
  }

  @override
  Future<List<UserListModel>> getAllUsers() async {
    try {
      final response = await _dio.get(ApiEndpoints.adminLatestUsers);

      if (response.statusCode == 200) {
        final users = (response.data['results'] as List)
            .map((users) => UserListModel.fromJson(users))
            .toList();
        return users;
      } else {
        throw Exception("Failed to load users");
      }
    } on NetworkExceptions catch (e) {
      print(e);
      throw Exception(e);
    } catch (e) {
      throw Exception("Something went wrong: $e");
    }
  }
}
