class DashboardModel {
  final String totalEnrollments;
  final String percentageChangeInEnrollments;
  final String totalVerifications;
  final String percentageChangeInVerifications;
  final String totalFailedVerifications;
  final String percentageChangeInFailedVerifications;

  DashboardModel({
    required this.totalEnrollments,
    required this.percentageChangeInEnrollments,
    required this.totalVerifications,
    required this.percentageChangeInVerifications,
    required this.totalFailedVerifications,
    required this.percentageChangeInFailedVerifications,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalEnrollments: json['total_enrollments']?.toString() ?? '0',
      percentageChangeInEnrollments:
          json['percentage_change_in_enrollments']?.toString() ?? '0%',
      totalVerifications: json['total_verifications']?.toString() ?? '0',
      percentageChangeInVerifications:
          json['percentage_change_in_verifications']?.toString() ?? '0%',
      totalFailedVerifications:
          json['total_failed_verifications']?.toString() ?? '0',
      percentageChangeInFailedVerifications:
          json['percentage_change_in_failed_verifications']?.toString() ?? '0%',
    );
  }

  factory DashboardModel.empty() {
    return DashboardModel(
      totalEnrollments: '0',
      percentageChangeInEnrollments: '0',
      totalVerifications: '0',
      percentageChangeInVerifications: '0',
      totalFailedVerifications: '0',
      percentageChangeInFailedVerifications: '0',
    );
  }
}
