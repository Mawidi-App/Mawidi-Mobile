
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import 'package:mawidi_mobile/screens/auth/auth_guard.dart';
import 'package:mawidi_mobile/screens/auth/login_screen.dart';
import 'package:mawidi_mobile/screens/patient/patient_dashboard.dart';
import 'package:mawidi_mobile/services/auth_service.dart';
import 'package:mawidi_mobile/services/doctor_service.dart';

void main() {
  group('AuthGuard Widget Tests', () {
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

    Future<void> openApp(WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: AuthGuard(
            authService: service,
            doctorService: DoctorService(firestore: firestore),
          ),
        ),
      );

      await tester.pumpAndSettle();
    }

    // Test 1: No active session
    testWidgets(
      'Should show LoginScreen when user is not signed in',
          (tester) async {
        await openApp(tester);

        expect(find.byType(LoginScreen), findsOneWidget);
        expect(find.byType(PatientDashboard), findsNothing);
      },
    );

    // Test 2: Active patient session
    testWidgets(
      'Should show dashboard for active patient',
          (tester) async {
        await service.register(
          'Test Patient',
          'patient@example.com',
          '0591234567',
          'Test123456',
        );

        await openApp(tester);

        expect(
          find.byType(PatientDashboard),
          findsOneWidget,
        );

        expect(
          find.text('أهلاً، Test Patient!'),
          findsOneWidget,
        );

        expect(find.byType(LoginScreen), findsNothing);
      },
    );

    // Test 3: Inactive patient session
    testWidgets(
      'Should deny access for inactive patient',
          (tester) async {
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

        await openApp(tester);

        expect(find.byType(PatientDashboard), findsNothing);

        expect(
          find.text('تعذر الوصول إلى حسابك'),
          findsOneWidget,
        );
      },
    );

    // Test 4: Unauthorized clinic admin
    testWidgets(
      'Should deny access for clinic admin',
          (tester) async {
        final user = await service.register(
          'Clinic Admin',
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

        await openApp(tester);

        expect(find.byType(PatientDashboard), findsNothing);

        expect(
          find.text('تعذر الوصول إلى حسابك'),
          findsOneWidget,
        );
      },
    );

    // Test 5: Logout
    testWidgets(
      'Should return to LoginScreen after logout',
          (tester) async {
        await service.register(
          'Test Patient',
          'patient@example.com',
          '0591234567',
          'Test123456',
        );

        await openApp(tester);

        expect(
          find.byType(PatientDashboard),
          findsOneWidget,
        );

        await tester.tap(find.text('حسابي'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('تسجيل الخروج'));
        await tester.pumpAndSettle();

        expect(find.byType(LoginScreen), findsOneWidget);
        expect(find.byType(PatientDashboard), findsNothing);
        expect(auth.currentUser, isNull);
      },
    );

    // Test 6: Missing user data
    testWidgets(
      'Should deny access when user data is missing',
          (tester) async {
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

        await openApp(tester);

        expect(find.byType(PatientDashboard), findsNothing);

        expect(
          find.text('تعذر الوصول إلى حسابك'),
          findsOneWidget,
        );
      },
    );
  });
}
