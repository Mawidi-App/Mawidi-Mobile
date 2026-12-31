class DoctorModel {
  final String id;
  final String clinicId;
  final String name;
  final String specialty;
  final double consultationFee;
  final bool isActive;
  final String? photoUrl;

  const DoctorModel({
    required this.id,
    required this.clinicId,
    required this.name,
    required this.specialty,
    required this.consultationFee,
    required this.isActive,
    this.photoUrl,
  });

  factory DoctorModel.fromMap(String id, Map<String, dynamic> map) {
    return DoctorModel(
      id: id,
      clinicId: map['clinicId'] ?? '',
      name: map['name'] ?? '',
      specialty: map['specialty'] ?? '',
      consultationFee: (map['consultationFee'] as num?)?.toDouble() ?? 0,
      isActive: map['isActive'] ?? false,
      photoUrl: map['photoUrl'] as String?,
    );
  }
}
