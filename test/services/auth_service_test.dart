

import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import 'package:mawidi_mobile/services/auth_service.dart';

void main() {
  group('AuthService Tests', () {
    late MockFirebaseAuth auth;
    late FakeFirebaseFirestore firestore;
    late AuthService service;

    setUp(() {
      auth = MockFirebaseAuth();
      firestore = FakeFirebaseFirestore();

      service = AuthService(
        auth: auth,
        firestore: firestore,
      );
    });

    test('Should register patient successfully', () async {
      // Arrange
      const name = 'Test Patient';
      const email = 'patient@example.com';
      const phone = '0591234567';
      const password = 'Test123456';

      // Act
      final user = await service.register(
        name,
        email,
        phone,
        password,
      );

      // Assert
      expect(user.name, name);
      expect(user.email, email);
      expect(user.phone, phone);
      expect(user.role, 'patient');
      expect(user.isActive, true);
      expect(auth.currentUser, isNotNull);
    });

    test('Should save patient data in Firestore', () async {
      // Arrange & Act
      final user = await service.register(
        'Test Patient',
        'patient@example.com',
        '0591234567',
        'Test123456',
      );

      final doc = await firestore
          .collection('users')
          .doc(user.uid)
          .get();

      // Assert
      expect(doc.exists, true);
      expect(doc.data()?['name'], 'Test Patient');
      expect(doc.data()?['email'], 'patient@example.com');
      expect(doc.data()?['phone'], '0591234567');
      expect(doc.data()?['role'], 'patient');
      expect(doc.data()?['isActive'], true);
    });

    test('Should not store password in Firestore', () async {
      // Arrange & Act
      final user = await service.register(
        'Test Patient',
        'patient@example.com',
        '0591234567',
        'Test123456',
      );

      final doc = await firestore
          .collection('users')
          .doc(user.uid)
          .get();

      // Assert
      expect(doc.data()!.containsKey('password'), false);
    });

    test('Should trim patient input data', () async {
      // Arrange & Act
      final user = await service.register(
        '  Test Patient  ',
        '  patient@example.com  ',
        '  0591234567  ',
        'Test123456',
      );

      // Assert
      expect(user.name, 'Test Patient');
      expect(user.email, 'patient@example.com');
      expect(user.phone, '0591234567');
    });

    test('Should logout successfully', () async {
      // Arrange
      await service.register(
        'Test Patient',
        'patient@example.com',
        '0591234567',
        'Test123456',
      );

      // Act
      await service.logout();

      // Assert
      expect(auth.currentUser, isNull);
    });
  });
}
