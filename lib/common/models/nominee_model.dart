class NomineeModel {
  final int id;
  final String nomineePensionId;
  final String name;
  final String relation;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  NomineeModel({
    required this.id,
    required this.nomineePensionId,
    required this.name,
    required this.relation,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NomineeModel.fromJson(Map<String, dynamic> json) {
    return NomineeModel(
      id: json['id'] ?? 0,
      nomineePensionId: json['nominee_pension_id'] ?? '',
      name: json['name'] ?? '',
      relation: json['relation'] ?? '',
      isActive: json['is_active'] ?? false,
      createdAt: DateTime.parse(json['created_at'] ?? ''),
      updatedAt: DateTime.parse(json['updated_at'] ?? ''),
    );
  }
}
