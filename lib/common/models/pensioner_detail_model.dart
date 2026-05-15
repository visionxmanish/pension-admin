import 'package:pension_admin/common/models/nominee_model.dart';

class PensionerDetailModel {
  final int id;
  final String pensionId;
  final String name;
  final bool isActive;
  final bool isDeceased;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<NomineeModel> nominees;

  PensionerDetailModel({
    required this.id,
    required this.pensionId,
    required this.name,
    required this.isActive,
    required this.isDeceased,
    required this.createdAt,
    required this.updatedAt,
    required this.nominees,
  });

  factory PensionerDetailModel.fromJson(Map<String, dynamic> json) {
    return PensionerDetailModel(
      id: json['id'] ?? 0,
      pensionId: json['pension_id'] ?? '',
      name: json['name'] ?? '',
      isActive: json['is_active'] ?? false,
      isDeceased: json['is_deceased'] ?? false,
      createdAt: DateTime.parse(json['created_at'] ?? ''),
      updatedAt: DateTime.parse(json['updated_at'] ?? ''),
      nominees: (json['nominees'] as List<dynamic>?)
              ?.map((e) => NomineeModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
