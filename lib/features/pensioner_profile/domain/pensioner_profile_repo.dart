import 'package:pension_admin/common/models/pensioner_detail_model.dart';

abstract class PensionerProfileRepo {
  Future<void> addNominee(
    String uid,
    String name,
    String relationship,
    String phone,
  );
  Future<void> addBankDetails(
    String uid,
    String bankName,
    String accountNumber,
    String ifscCode,
  );
  Future<void> addBiometrics(
    String uid,
    String biometricsType,
    String token,
    String url,
  );
  Future<void> updatePensioner(String uid, Map<String, dynamic> data);
  Future<PensionerDetailModel> getPensionerDetail(String uid);
}
