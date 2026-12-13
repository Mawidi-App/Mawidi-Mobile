
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import 'package:mawidi_mobile/screens/auth/forgot_password_screen.dart';
import 'package:mawidi_mobile/screens/auth/login_screen.dart';
import 'package:mawidi_mobile/services/auth_service.dart';

class FakeAuthService extends AuthService {
  String? requestedEmail;
  bool shouldFail = false;

  FakeAuthService()
      : super(
    auth: MockFirebaseAuth(),
    firestore: FakeFirebaseFirestore(),
  );

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    requestedEmail = email;

    if (shouldFail) {
      throw FirebaseAuthException(
        code: 'network-request-failed',
      );
    }
  }
}

void main() {
  group('ForgotPasswordScreen Tests', () {
    late FakeAuthService service;

    setUp(() {
      service = FakeAuthService();
    });

    Future<void> openScreen(WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: ForgotPasswordScreen(
            authService: service,
          ),
        ),
      );

      await tester.pumpAndSettle();
    }

    testWidgets(
      'Should display forgot password screen',
          (tester) async {
        await openScreen(tester);

        expect(
          find.text('Forgot Password?'),
          findsOneWidget,
        );

        expect(
          find.text('Send Reset Link'),
          findsOneWidget,
        );

        expect(
          find.text('Back to Sign In'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Should reject invalid email',
          (tester) async {
        await openScreen(tester);

        await tester.enterText(
          find.byType(TextFormField),
          'invalid-email',
        );

        await tester.tap(
          find.text('Send Reset Link'),
        );

        await tester.pumpAndSettle();

        expect(service.requestedEmail, isNull);
      },
    );

    testWidgets(
      'Should send password reset request successfully',
          (tester) async {
        await openScreen(tester);

        await tester.enterText(
          find.byType(TextFormField),
          'patient@example.com',
        );

        await tester.tap(
          find.text('Send Reset Link'),
        );

        await tester.pumpAndSettle();

        expect(
          service.requestedEmail,
          'patient@example.com',
        );

        expect(
          find.text(
            'If an account exists for this email, '
                'a password reset link has been sent.',
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Should display network error',
          (tester) async {
        service.shouldFail = true;

        await openScreen(tester);

        await tester.enterText(
          find.byType(TextFormField),
          'patient@example.com',
        );

        await tester.tap(
          find.text('Send Reset Link'),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('Please check your internet connection'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Should navigate back to login screen',
          (tester) async {
        await openScreen(tester);

        await tester.tap(
          find.text('Back to Sign In'),
        );

        await tester.pumpAndSettle();

        expect(
          find.byType(LoginScreen),
          findsOneWidget,
        );
      },
    );
  });
}

