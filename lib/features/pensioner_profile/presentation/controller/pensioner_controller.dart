import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pension_admin/features/pensioner_profile/domain/pensioner_profile_repo.dart';
import 'package:pension_admin/features/pensioner_profile/presentation/state/pensioner_state.dart';

class PensionerController extends StateNotifier<PensionerState> {
  final PensionerProfileRepo repo;

  PensionerController({required this.repo}) : super(PensionerState.initial());

  void nomineeIdChanged(String value) {
    if (value.isEmpty) {
      state = state.copyWith(
        newNomineeState: state.newNomineeState.copyWith(
          nomineePensionId: value,
          nomineePensionIdError: 'Please enter nominee ID',
        ),
      );
      return;
    }
    state = state.copyWith(
      newNomineeState: state.newNomineeState.copyWith(
        nomineePensionId: value,
        nomineePensionIdError: '',
      ),
    );
  }

  void nomineeNameChanged(String value) {
    if (value.isEmpty) {
      state = state.copyWith(
        newNomineeState: state.newNomineeState.copyWith(
          nomineeName: value,
          nomineeNameError: 'Please enter nominee name',
        ),
      );
      return;
    }
    state = state.copyWith(
      newNomineeState: state.newNomineeState.copyWith(
        nomineeName: value,
        nomineeNameError: '',
      ),
    );
  }

  void nomineeRelationshipChanged(String value) {
    if (value.isEmpty) {
      state = state.copyWith(
        newNomineeState: state.newNomineeState.copyWith(
          nomineeRelationship: value,
          nomineeRelationshipError: 'Please enter nominee relationship',
        ),
      );
      return;
    }
    state = state.copyWith(
      newNomineeState: state.newNomineeState.copyWith(
        nomineeRelationship: value,
        nomineeRelationshipError: '',
      ),
    );
  }

  Future<void> addNominee(
    String uid,
    String name,
    String relationship,
    String phone,
  ) async {
    try {
      state = state.copyWith(isLoading: true);
      await repo.addNominee(uid, name, relationship, phone);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addBankDetails(
    String uid,
    String bankName,
    String accountNumber,
    String ifscCode,
  ) async {
    try {
      state = state.copyWith(isLoading: true);
      await repo.addBankDetails(uid, bankName, accountNumber, ifscCode);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addBiometrics(
    String uid,
    String biometricsType,
    String token,
    String url,
  ) async {
    try {
      state = state.copyWith(isLoading: true);
      await repo.addBiometrics(uid, biometricsType, token, url);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> updatePensioner(String uid, Map<String, dynamic> data) async {
    try {
      state = state.copyWith(isLoading: true);
      await repo.updatePensioner(uid, data);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
