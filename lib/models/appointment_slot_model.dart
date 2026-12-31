class AppointmentSlotModel {
  final String id;
  final String doctorId;
  final String date; // 'YYYY-MM-DD'
  final String startTime; // 'HH:mm'
  final String endTime; // 'HH:mm'
  final bool isAvailable;
  final bool isBooked;

  const AppointmentSlotModel({
    required this.id,
    required this.doctorId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.isAvailable,
    required this.isBooked,
  });

  factory AppointmentSlotModel.fromMap(String id, Map<String, dynamic> map) {
    return AppointmentSlotModel(
      id: id,
      doctorId: map['doctorId'] ?? '',
      date: map['date'] ?? '',
      startTime: map['startTime'] ?? '',
      endTime: map['endTime'] ?? '',
      isAvailable: map['isAvailable'] ?? true,
      isBooked: map['isBooked'] ?? false,
    );
  }

  bool get isBookable => isAvailable && !isBooked;

  bool startsAfter(DateTime time) {
    final start = DateTime.tryParse('$date $startTime');
    return start != null && start.isAfter(time);
  }
}
