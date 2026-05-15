import 'package:dio/dio.dart';
import 'package:pension_admin/common/models/pensioner_detail_model.dart';
import 'package:pension_admin/constants/api_constants.dart';
import 'package:pension_admin/core/network/dio_client.dart';
import 'package:pension_admin/features/pensioner_profile/domain/pensioner_profile_repo.dart';

class PensionerProfileRepoImpl implements PensionerProfileRepo {
  final DioClient _dioClient = DioClient.instance;

  @override
  Future<void> addBankDetails(
    String uid,
    String bankName,
    String accountNumber,
    String ifscCode,
  ) {
    // TODO: implement addBankDetails
    throw UnimplementedError();
  }

  @override
  Future<void> addBiometrics(
    String uid,
    String biometricsType,
    String token,
    String url,
  ) {
    // TODO: implement addBiometrics
    throw UnimplementedError();
  }

  @override
  Future<void> addNominee(
    String uid,
    String name,
    String relationship,
    String phone,
  ) {
    // TODO: implement addNominee
    throw UnimplementedError();
  }

  @override
  Future<void> updatePensioner(String uid, Map<String, dynamic> data) {
    // TODO: implement updatePensioner
    throw UnimplementedError();
  }

  @override
  Future<PensionerDetailModel> getPensionerDetail(String uid) async {
    try {
      final data = await _dioClient.get(
        "${ApiEndpoints.getPensionerDetail}$uid/",
      );
      print("$data ---------------------");
      return PensionerDetailModel.fromJson(data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
