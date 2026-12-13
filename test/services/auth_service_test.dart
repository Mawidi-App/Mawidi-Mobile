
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

    // ==========================================
    // US01 - Patient Registration
    // ==========================================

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

    // ==========================================
    // US02 - Secure Patient Login
    // ==========================================

    test('Should login patient successfully', () async {
      // Arrange
      await service.register(
        'Test Patient',
        'patient@example.com',
        '0591234567',
        'Test123456',
      );

      await service.logout();

      // Act
      final user = await service.login(
        'patient@example.com',
        'Test123456',
      );

      // Assert
      expect(user.email, 'patient@example.com');
      expect(user.role, 'patient');
      expect(user.isActive, true);
      expect(auth.currentUser, isNotNull);
    });

    test('Should reject inactive patient', () async {
      // Arrange
      final user = await service.register(
        'Test Patient',
        'patient@example.com',
        '0591234567',
        'Test123456',
      );

      await firestore
          .collection('users')
          .doc(user.uid)
          .update({
        'isActive': false,
      });

      await service.logout();

      // Act & Assert
      await expectLater(
        service.login(
          'patient@example.com',
          'Test123456',
        ),
        throwsA(
          predicate(
                (e) => e.toString().contains(
              'Account is inactive',
            ),
          ),
        ),
      );

      expect(auth.currentUser, isNull);
    });

    test('Should reject clinic admin login', () async {
      // Arrange
      final user = await service.register(
        'Test User',
        'clinic@example.com',
        '0591234567',
        'Test123456',
      );

      await firestore
          .collection('users')
          .doc(user.uid)
          .update({
        'role': 'clinic_admin',
      });

      await service.logout();

      // Act & Assert
      await expectLater(
        service.login(
          'clinic@example.com',
          'Test123456',
        ),
        throwsA(
          predicate(
                (e) => e.toString().contains('Access denied'),
          ),
        ),
      );

      expect(auth.currentUser, isNull);
    });

    test('Should reject login when user data is missing',
            () async {
          // Arrange
          final user = await service.register(
            'Test Patient',
            'patient@example.com',
            '0591234567',
            'Test123456',
          );

          await firestore
              .collection('users')
              .doc(user.uid)
              .delete();

          await service.logout();

          // Act & Assert
          await expectLater(
            service.login(
              'patient@example.com',
              'Test123456',
            ),
            throwsA(
              predicate(
                    (e) => e.toString().contains(
                  'User data not found',
                ),
              ),
            ),
          );

          expect(auth.currentUser, isNull);
        });

    test('Should restore active patient session', () async {
      // Arrange
      final registeredUser = await service.register(
        'Test Patient',
        'patient@example.com',
        '0591234567',
        'Test123456',
      );

      // Act
      final user = await service.getCurrentUser();

      // Assert
      expect(user, isNotNull);
      expect(user!.uid, registeredUser.uid);
      expect(user.canAccessMobile, true);
    });

    test('Should return null when no user is signed in',
            () async {
          // Act
          final user = await service.getCurrentUser();

          // Assert
          expect(user, isNull);
        });

    test('Should reject platform admin login', () async {
      // Arrange
      final user = await service.register(
        'Test Admin',
        'admin@example.com',
        '0591234567',
        'Test123456',
      );

      await firestore
          .collection('users')
          .doc(user.uid)
          .update({
        'role': 'platform_admin',
      });

      await service.logout();

      // Act & Assert
      await expectLater(
        service.login(
          'admin@example.com',
          'Test123456',
        ),
        throwsA(
          predicate(
                (e) => e.toString().contains('Access denied'),
          ),
        ),
      );

      expect(auth.currentUser, isNull);
    });

    test('Should not restore inactive patient session',
            () async {
          // Arrange
          final user = await service.register(
            'Test Patient',
            'patient@example.com',
            '0591234567',
            'Test123456',
          );

          await firestore
              .collection('users')
              .doc(user.uid)
              .update({
            'isActive': false,
          });

          // Act
          final currentUser = await service.getCurrentUser();

          // Assert
          expect(currentUser, isNull);
        });

    test('Should not restore clinic admin session',
            () async {
          // Arrange
          final user = await service.register(
            'Test User',
            'clinic@example.com',
            '0591234567',
            'Test123456',
          );

          await firestore
              .collection('users')
              .doc(user.uid)
              .update({
            'role': 'clinic_admin',
          });

          // Act
          final currentUser = await service.getCurrentUser();

          // Assert
          expect(currentUser, isNull);
        });

    test('Should trim email during login', () async {
      // Arrange
      await service.register(
        'Test Patient',
        'patient@example.com',
        '0591234567',
        'Test123456',
      );

      await service.logout();

      // Act
      final user = await service.login(
        '  patient@example.com  ',
        'Test123456',
      );

      // Assert
      expect(user.email, 'patient@example.com');
      expect(user.canAccessMobile, true);
    });
  });
}
