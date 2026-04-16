import 'package:dio/dio.dart';
import 'package:pension_admin/constants/api_constants.dart';
import 'package:pension_admin/core/exception/network_exceptions.dart';
import 'package:pension_admin/features/dashboard/data/models/dashboard_model.dart';

abstract class DashboardRepo {
  Future<DashboardModel> getDashboardData();
}

class DashboardRepoImpl implements DashboardRepo {
  final Dio _dio = Dio(); // ✅ reuse instance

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
}
