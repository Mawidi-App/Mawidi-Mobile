import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import 'package:mawidi_mobile/services/doctor_service.dart';

void main() {
  group('DoctorService Tests', () {
    late FakeFirebaseFirestore firestore;
    late DoctorService service;

    setUp(() async {
      firestore = FakeFirebaseFirestore();
      service = DoctorService(firestore: firestore);

      await firestore.collection('clinics').doc('clinic1').set({
        'name': 'Al Shifa Clinic',
        'address': 'Gaza City',
        'phone': '0599111222',
      });

      await firestore.collection('doctors').doc('doc1').set({
        'clinicId': 'clinic1',
        'name': 'Ahmad Khalil',
        'specialty': 'Cardiology',
        'consultationFee': 50.0,
        'photoUrl': 'https://example.com/ahmad.jpg',
        'isActive': true,
      });

      await firestore.collection('doctors').doc('doc2').set({
        'clinicId': 'clinic1',
        'name': 'Sara Yousef',
        'specialty': 'Dermatology',
        'consultationFee': 40.0,
        'isActive': true,
      });

      await firestore.collection('doctors').doc('doc3').set({
        'clinicId': 'clinic1',
        'name': 'Inactive Doctor',
        'specialty': 'Cardiology',
        'consultationFee': 30.0,
        'isActive': false,
      });

      await firestore.collection('appointment_slots').doc('slot1').set({
        'doctorId': 'doc1',
        'date': '2026-12-28',
        'startTime': '09:00',
        'endTime': '09:30',
        'isAvailable': true,
        'isBooked': false,
      });

      await firestore.collection('appointment_slots').doc('slot2').set({
        'doctorId': 'doc1',
        'date': '2026-12-29',
        'startTime': '10:00',
        'endTime': '10:30',
        'isAvailable': true,
        'isBooked': true,
      });
    });

    // ==========================================
    // US06 - Search For Doctors
    // ==========================================

    test('Should return only active doctors when query is empty', () async {
      final results = await service.searchDoctors('');

      expect(results.length, 2);
      expect(results.any((d) => d.name == 'Inactive Doctor'), isFalse);
    });

    test('Should search doctors by name', () async {
      final results = await service.searchDoctors('ahmad');

      expect(results.length, 1);
      expect(results.first.name, 'Ahmad Khalil');
      expect(results.first.photoUrl, 'https://example.com/ahmad.jpg');
    });

    test('Should search doctors by specialty', () async {
      final results = await service.searchDoctors('dermatology');

      expect(results.length, 1);
      expect(results.first.specialty, 'Dermatology');
    });

    test('Should return empty list when no doctor matches', () async {
      final results = await service.searchDoctors('xyz');

      expect(results, isEmpty);
    });

    test('Should get clinic by id', () async {
      final clinic = await service.getClinic('clinic1');

      expect(clinic, isNotNull);
      expect(clinic!.name, 'Al Shifa Clinic');
    });

    test('Should return only bookable slots sorted by date', () async {
      final slots = await service.getAvailableSlots(
        'doc1',
        now: DateTime(2026, 12, 27),
      );

      expect(slots.length, 1);
      expect(slots.first.date, '2026-12-28');
    });

    test('Should hide slots that have already started', () async {
      final slots = await service.getAvailableSlots(
        'doc1',
        now: DateTime(2026, 12, 28, 9, 1),
      );

      expect(slots, isEmpty);
    });
  });
}
