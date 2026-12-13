
import 'package:flutter_test/flutter_test.dart';
import 'package:mawidi_mobile/models/user_model.dart';

void main() {
  group('UserModel Tests', () {
    test('Should create patient from Firestore data', () {
      // Arrange
      final data = {
        'name': 'Test Patient',
        'email': 'patient@example.com',
        'phone': '0591234567',
        'role': 'patient',
        'isActive': true,
      };

      // Act
      final user = UserModel.fromMap('patient123', data);

      // Assert
      expect(user.uid, 'patient123');
      expect(user.name, 'Test Patient');
      expect(user.email, 'patient@example.com');
      expect(user.phone, '0591234567');
      expect(user.role, 'patient');
      expect(user.isActive, true);
    });

    test('Should convert user to Firestore map', () {
      // Arrange
      final user = UserModel(
        uid: 'patient123',
        name: 'Test Patient',
        email: 'patient@example.com',
        phone: '0591234567',
        role: 'patient',
        isActive: true,
      );

      // Act
      final data = user.toMap();

      // Assert
      expect(data['name'], 'Test Patient');
      expect(data['email'], 'patient@example.com');
      expect(data['phone'], '0591234567');
      expect(data['role'], 'patient');
      expect(data['isActive'], true);
      expect(data.containsKey('password'), false);
    });

    test('Should identify patient role correctly', () {
      // Arrange
      final data = {
        'role': 'patient',
        'isActive': true,
      };

      // Act
      final user = UserModel.fromMap('patient123', data);

      // Assert
      expect(user.isPatient, true);
    });

    test('Should allow active patient mobile access', () {
      // Arrange
      final data = {
        'role': 'patient',
        'isActive': true,
      };

      // Act
      final user = UserModel.fromMap('patient123', data);

      // Assert
      expect(user.canAccessMobile, true);
    });

    test('Should deny inactive patient mobile access', () {
      // Arrange
      final data = {
        'role': 'patient',
        'isActive': false,
      };

      // Act
      final user = UserModel.fromMap('patient123', data);

      // Assert
      expect(user.canAccessMobile, false);
    });

    test('Should deny platform admin mobile access', () {
      // Arrange
      final data = {
        'role': 'platform_admin',
        'isActive': true,
      };

      // Act
      final user = UserModel.fromMap('admin123', data);

      // Assert
      expect(user.isPatient, false);
      expect(user.canAccessMobile, false);
    });

    test('Should deny clinic manager mobile access', () {
      // Arrange
      final data = {
        'role': 'clinic_admin',
        'isActive': true,
      };

      // Act
      final user = UserModel.fromMap('clinic123', data);

      // Assert
      expect(user.canAccessMobile, false);
    });

    test('Should handle missing fields safely', () {
      // Arrange
      final data = <String, dynamic>{};

      // Act
      final user = UserModel.fromMap('user123', data);

      // Assert
      expect(user.name, '');
      expect(user.email, '');
      expect(user.phone, '');
      expect(user.role, '');
      expect(user.isActive, false);
      expect(user.canAccessMobile, false);
    });
  });
}
