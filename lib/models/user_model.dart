class UserModel {
  int userId;
  int employeeId;
  String username;
  String firstName;
  String lastName;
  String email;
  String role;
  int roleId;
  int companyId;

  UserModel({
    required this.userId,
    required this.employeeId,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    required this.roleId,
    required this.companyId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: _toInt(json["user_id"]),
      employeeId: _toInt(json["employee_id"]),   // 🔥 IMPORTNAT FIX
      username: json["username"] ?? "",
      firstName: json["first_name"] ?? "",
      lastName: json["last_name"] ?? "",
      email: json["email"] ?? "",
      role: json["role"] ?? "",
      roleId: _toInt(json["role_id"]),
      companyId: _toInt(json["company_id"]),
    );
  }
}

int _toInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}
