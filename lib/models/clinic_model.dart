class ClinicModel {
  final String id;
  final String name;
  final String address;
  final String phone;

  const ClinicModel({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
  });

  factory ClinicModel.fromMap(String id, Map<String, dynamic> map) {
    return ClinicModel(
      id: id,
      name: map['name'] ?? '',
      address: map['address'] ?? '',
      phone: map['phone'] ?? '',
    );
  }
}
