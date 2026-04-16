import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pension_admin/features/dashboard/data/models/dashboard_model.dart';
import 'package:pension_admin/features/dashboard/domain/dashboard_repo.dart';

class DashboardState {
  final bool isLoading;
  final String? error;
  final DashboardModel dashboardData;

  DashboardState({
    this.isLoading = false,
    this.error,
    required this.dashboardData,
  });

  DashboardState copyWith({
    bool? isLoading,
    String? error,
    DashboardModel? dashboardData,
  }) {
    return DashboardState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      dashboardData: dashboardData ?? this.dashboardData,
    );
  }
}

final dashboardControllerProvider =
    AutoDisposeNotifierProvider<DashboardController, DashboardState>(
      DashboardController.new,
    );

class DashboardController extends AutoDisposeNotifier<DashboardState> {
  @override
  DashboardState build() {
    fetchDashboardData();
    return DashboardState(dashboardData: DashboardModel.empty());
  }

  Future<void> fetchDashboardData() async {
    state = state.copyWith(isLoading: true);
    final repo = DashboardRepoImpl();
    final DashboardModel response = await repo.getDashboardData();
    state = state.copyWith(dashboardData: response, isLoading: false);
  }
}
