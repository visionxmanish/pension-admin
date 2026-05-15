import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pension_admin/common/models/pensioner_detail_model.dart';
import 'package:pension_admin/features/pensioner_profile/data/pensioner_profile_repo_impl.dart';
import 'package:pension_admin/features/pensioner_profile/domain/pensioner_profile_repo.dart';
import 'package:pension_admin/features/pensioner_profile/presentation/controller/pensioner_controller.dart';
import 'package:pension_admin/features/pensioner_profile/presentation/state/pensioner_state.dart';

final pensionerProfileRepoProvider = Provider<PensionerProfileRepo>((ref) {
  return PensionerProfileRepoImpl();
});

final pensionerProfileControllerProvider =
    StateNotifierProvider<PensionerController, PensionerState>((ref) {
      final repo = ref.watch(pensionerProfileRepoProvider);
      return PensionerController(repo: repo);
    });

final pensionerDetailProvider =
    FutureProvider.family<PensionerDetailModel, String>((ref, uid) async {
      final repo = ref.watch(pensionerProfileRepoProvider);
      return repo.getPensionerDetail(uid);
    });
