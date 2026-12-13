
class UserModel {
  final String uid;
  final String name;
  final String email;
  final String phone;
  final String role;
  final bool isActive;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.isActive,
  });

  factory UserModel.fromMap(
      String uid,
      Map<String, dynamic> data,
      ) {
    return UserModel(
      uid: uid,
      name: data['name'] as String? ?? '',
      email: data['email'] as String? ?? '',
      phone: data['phone'] as String? ?? '',
      role: data['role'] as String? ?? '',
      isActive: data['isActive'] == true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'isActive': isActive,
    };
  }

  bool get isPatient => role == 'patient';

  bool get canAccessMobile => isActive && isPatient;
}

