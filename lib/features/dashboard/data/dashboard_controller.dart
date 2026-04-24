import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pension_admin/features/dashboard/data/models/dashboard_model.dart';
import 'package:pension_admin/features/dashboard/data/models/user_list_model.dart';
import 'package:pension_admin/features/dashboard/domain/dashboard_repo.dart';

/// ---------------- STATE ----------------
class DashboardState {
  final bool isLoading;
  final String? error;
  final DashboardModel dashboardData;
  final List<UserListModel> users;

  const DashboardState({
    this.isLoading = false,
    this.error,
    required this.dashboardData,
    this.users = const [],
  });

  DashboardState copyWith({
    bool? isLoading,
    String? error,
    DashboardModel? dashboardData,
    List<UserListModel>? users,
  }) {
    return DashboardState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      dashboardData: dashboardData ?? this.dashboardData,
      users: users ?? this.users,
    );
  }

  factory DashboardState.initial() {
    return DashboardState(dashboardData: DashboardModel.empty(), users: []);
  }
}

/// ---------------- CONTROLLER ----------------
final dashboardControllerProvider =
    AutoDisposeAsyncNotifierProvider<DashboardController, DashboardState>(
      DashboardController.new,
    );

class DashboardController extends AutoDisposeAsyncNotifier<DashboardState> {
  DashboardRepo get _repo => ref.read(dashboardRepoProvider);

  @override
  Future<DashboardState> build() async {
    // _repo = ref.watch(dashboardRepoProvider);
    return fetchAllData();
  }

  Future<DashboardState> fetchAllData() async {
    final dashboardData = await _repo.getDashboardData();
    final users = await _repo.getAllUsers();

    return DashboardState(
      dashboardData: dashboardData,
      users: users,
      isLoading: false,
    );
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => fetchAllData());
  }
}
