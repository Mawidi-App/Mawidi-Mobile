

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import 'package:mawidi_mobile/screens/auth/login_screen.dart';
import 'package:mawidi_mobile/screens/auth/register_screen.dart';
import 'package:mawidi_mobile/services/auth_service.dart';
import 'package:mawidi_mobile/widgets/app_logo.dart';

void main() {
  group('LoginScreen Widget Tests', () {
    late AuthService service;
    late MockFirebaseAuth auth;
    late FakeFirebaseFirestore firestore;

    setUp(() {
      auth = MockFirebaseAuth();
      firestore = FakeFirebaseFirestore();

      service = AuthService(
        auth: auth,
        firestore: firestore,
      );
    });

    Future<void> openScreen(WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(authService: service),
        ),
      );

      await tester.pumpAndSettle();
    }

    testWidgets('Should display login screen elements',
            (tester) async {
          await openScreen(tester);

          expect(find.byType(AppLogo), findsOneWidget);
          expect(find.text('أهلاً بعودتك!'), findsOneWidget);
          expect(find.text('البريد الإلكتروني'), findsOneWidget);
          expect(find.text('كلمة المرور'), findsOneWidget);
          expect(find.text('تسجيل الدخول'), findsOneWidget);
          expect(find.text('إنشاء حساب'), findsOneWidget);
          expect(find.byType(TextFormField), findsNWidgets(2));
        });

    testWidgets('Should validate empty fields',
            (tester) async {
          await openScreen(tester);

          await tester.ensureVisible(find.text('تسجيل الدخول'));
          await tester.tap(find.text('تسجيل الدخول'));
          await tester.pumpAndSettle();

          expect(
            find.text('يرجى إدخال بريدك الإلكتروني'),
            findsOneWidget,
          );

          expect(
            find.text('يرجى إدخال كلمة المرور'),
            findsOneWidget,
          );
        });

    testWidgets('Should reject invalid email',
            (tester) async {
          await openScreen(tester);

          await tester.enterText(
            find.byType(TextFormField).at(0),
            'invalid-email',
          );

          await tester.enterText(
            find.byType(TextFormField).at(1),
            'Test123456',
          );

          await tester.ensureVisible(find.text('تسجيل الدخول'));
          await tester.tap(find.text('تسجيل الدخول'));
          await tester.pumpAndSettle();

          expect(
            find.text('أدخل بريداً إلكترونياً صحيحاً'),
            findsOneWidget,
          );
        });

    testWidgets('Should toggle password visibility',
            (tester) async {
          await openScreen(tester);

          final passwordField = find.byType(EditableText).at(1);

          expect(
            tester.widget<EditableText>(passwordField).obscureText,
            true,
          );

          await tester.tap(find.byIcon(Icons.visibility_off));
          await tester.pumpAndSettle();

          expect(
            tester.widget<EditableText>(passwordField).obscureText,
            false,
          );

          await tester.tap(find.byIcon(Icons.visibility));
          await tester.pumpAndSettle();

          expect(
            tester.widget<EditableText>(passwordField).obscureText,
            true,
          );
        });

    testWidgets('Should login patient successfully',
            (tester) async {
          await service.register(
            'Test Patient',
            'patient@example.com',
            '0591234567',
            'Test123456',
          );

          await service.logout();

          await openScreen(tester);

          await tester.enterText(
            find.byType(TextFormField).at(0),
            'patient@example.com',
          );

          await tester.enterText(
            find.byType(TextFormField).at(1),
            'Test123456',
          );

          await tester.ensureVisible(find.text('تسجيل الدخول'));
          await tester.tap(find.text('تسجيل الدخول'));
          await tester.pumpAndSettle();

          expect(
            find.text('تم تسجيل الدخول بنجاح'),
            findsOneWidget,
          );

          expect(auth.currentUser, isNotNull);
        });

    testWidgets('Should navigate to registration screen',
            (tester) async {
          await openScreen(tester);

          await tester.ensureVisible(find.text('إنشاء حساب'));
          await tester.tap(find.text('إنشاء حساب'));
          await tester.pumpAndSettle();

          expect(
            find.byType(RegisterScreen),
            findsOneWidget,
          );

          expect(
            find.text('أنشئ حسابك'),
            findsOneWidget,
          );
        });
  });
}
