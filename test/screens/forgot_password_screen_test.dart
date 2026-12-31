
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
          find.text('نسيت كلمة المرور؟'),
          findsOneWidget,
        );

        expect(
          find.text('إرسال رابط إعادة التعيين'),
          findsOneWidget,
        );

        expect(
          find.text('العودة لتسجيل الدخول'),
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
          find.text('إرسال رابط إعادة التعيين'),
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
          find.text('إرسال رابط إعادة التعيين'),
        );

        await tester.pumpAndSettle();

        expect(
          service.requestedEmail,
          'patient@example.com',
        );

        expect(
          find.text(
            'إذا كان هناك حساب مرتبط بهذا البريد، '
                'فسيصلك رابط لإعادة تعيين كلمة المرور.',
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
          find.text('إرسال رابط إعادة التعيين'),
        );

        await tester.pumpAndSettle();

        expect(
          find.text('يرجى التحقق من اتصال الإنترنت'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Should navigate back to login screen',
          (tester) async {
        await openScreen(tester);

        await tester.tap(
          find.text('العودة لتسجيل الدخول'),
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

