class ApiConstants {
  static const String baseUrl = "http://192.168.111.49:8000/";
  static const String authLogin = "auth/login/";
  static const adminDashboard = "api-admin/dashboard/";
  static const adminLatestUsers = "api-admin/users/latest/";
  static const adminUsers = "api-admin/users/";
  static const String register = "register/";

  static const String getPensionerDetail = "api-admin/users/";
}

class ApiEndpoints {
  static const String login =
      "${ApiConstants.baseUrl}${ApiConstants.authLogin}";
  static const String adminDashboard =
      "${ApiConstants.baseUrl}${ApiConstants.adminDashboard}";

  static const String register =
      "${ApiConstants.baseUrl}${ApiConstants.register}";
  static const String adminUsers =
      "${ApiConstants.baseUrl}${ApiConstants.adminUsers}";

  static const String adminLatestUsers =
      "${ApiConstants.baseUrl}${ApiConstants.adminLatestUsers}";

  static const String getPensionerDetail =
      "${ApiConstants.baseUrl}${ApiConstants.getPensionerDetail}";
}
