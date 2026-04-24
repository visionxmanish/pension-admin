class UserListModel {
  final int id;
  final String pensionId;
  final String name;
  final bool isActive;
  final bool isDeceased;
  final String createdAt;
  final String updatedAt;
  final List<dynamic> nominees;

  UserListModel({
    required this.id,
    required this.pensionId,
    required this.name,
    required this.isActive,
    required this.isDeceased,
    required this.createdAt,
    required this.updatedAt,
    required this.nominees,
  });

  factory UserListModel.fromJson(Map<String, dynamic> json) {
    return UserListModel(
      id: json['id'],
      pensionId: json['pension_id'],
      name: json['name'],
      isActive: json['is_active'],
      isDeceased: json['is_deceased'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      nominees: json['nominees'],
    );
  }

  factory UserListModel.empty() {
    return UserListModel(
      id: 0,
      pensionId: '',
      name: '',
      isActive: false,
      isDeceased: false,
      createdAt: '',
      updatedAt: '',
      nominees: [],
    );
  }
}
