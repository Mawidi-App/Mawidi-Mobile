import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/appointment_slot_model.dart';
import '../models/clinic_model.dart';
import '../models/doctor_model.dart';

class DoctorService {
  final FirebaseFirestore _firestore;

  DoctorService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  // Search Active Doctors By Name Or Specialty
  Future<List<DoctorModel>> searchDoctors(String query) async {
    final snapshot = await _firestore
        .collection('doctors')
        .where('isActive', isEqualTo: true)
        .get();

    final doctors = snapshot.docs
        .map((doc) => DoctorModel.fromMap(doc.id, doc.data()))
        .toList();

    final normalizedQuery = query.trim().toLowerCase();

    if (normalizedQuery.isEmpty) {
      return doctors;
    }

    return doctors.where((doctor) {
      return doctor.name.toLowerCase().contains(normalizedQuery) ||
          doctor.specialty.toLowerCase().contains(normalizedQuery);
    }).toList();
  }

  // Get Clinic By Id
  Future<ClinicModel?> getClinic(String clinicId) async {
    final doc = await _firestore.collection('clinics').doc(clinicId).get();

    if (!doc.exists || doc.data() == null) {
      return null;
    }

    return ClinicModel.fromMap(doc.id, doc.data()!);
  }

  // Get Bookable Slots For A Doctor
  Future<List<AppointmentSlotModel>> getAvailableSlots(
    String doctorId, {
    DateTime? now,
  }) async {
    final currentTime = now ?? DateTime.now();
    final snapshot = await _firestore
        .collection('appointment_slots')
        .where('doctorId', isEqualTo: doctorId)
        .get();

    final slots = snapshot.docs
        .map((doc) => AppointmentSlotModel.fromMap(doc.id, doc.data()))
        .where((slot) => slot.isBookable && slot.startsAfter(currentTime))
        .toList();

    slots.sort((a, b) {
      final dateCompare = a.date.compareTo(b.date);
      return dateCompare != 0
          ? dateCompare
          : a.startTime.compareTo(b.startTime);
    });

    return slots;
  }
}
