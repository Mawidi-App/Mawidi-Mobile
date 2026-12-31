
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import 'package:mawidi_mobile/screens/auth/register_screen.dart';
import 'package:mawidi_mobile/services/auth_service.dart';

void main() {
  Future<void> setupScreen(WidgetTester tester) async {
    final service = AuthService(
      auth: MockFirebaseAuth(),
      firestore: FakeFirebaseFirestore(),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: RegisterScreen(authService: service),
      ),
    );
  }

  group('RegisterScreen Tests', () {
    testWidgets('Should display registration fields',
            (tester) async {
          // Arrange & Act
          await setupScreen(tester);

          // Assert
          expect(find.byType(TextFormField), findsNWidgets(5));
          expect(find.text('إنشاء الحساب'), findsOneWidget);
        });

    testWidgets('Should validate empty fields',
            (tester) async {
          // Arrange
          await setupScreen(tester);

          // Act
          await tester.ensureVisible(find.text('إنشاء الحساب'));
          await tester.tap(find.text('إنشاء الحساب'));
          await tester.pumpAndSettle();

          // Assert
          expect(find.text('يرجى إدخال اسمك'), findsOneWidget);
          expect(find.text('يرجى إدخال بريدك الإلكتروني'), findsOneWidget);
          expect(find.text('يرجى إدخال رقم هاتفك'), findsOneWidget);
          expect(find.text('يرجى إدخال كلمة المرور'), findsOneWidget);
        });

    testWidgets('Should reject invalid email',
            (tester) async {
          // Arrange
          await setupScreen(tester);

          // Act
          final emailField = find.byType(TextFormField).at(1);

          await tester.ensureVisible(emailField);
          await tester.enterText(emailField, 'invalid-email');

          await tester.ensureVisible(find.text('إنشاء الحساب'));
          await tester.tap(find.text('إنشاء الحساب'));
          await tester.pumpAndSettle();

          // Assert
          expect(find.text('أدخل بريداً إلكترونياً صحيحاً'), findsOneWidget);
        });

    testWidgets('Should reject short password',
            (tester) async {
          // Arrange
          await setupScreen(tester);

          // Act
          final passwordField = find.byType(TextFormField).at(3);

          await tester.ensureVisible(passwordField);
          await tester.enterText(passwordField, '123');

          await tester.ensureVisible(find.text('إنشاء الحساب'));
          await tester.tap(find.text('إنشاء الحساب'));
          await tester.pumpAndSettle();

          // Assert
          expect(
            find.text('يجب أن تتكون كلمة المرور من 8 أحرف على الأقل'),
            findsOneWidget,
          );
        });

    testWidgets('Should reject mismatched passwords',
            (tester) async {
          // Arrange
          await setupScreen(tester);

          // Act
          final passwordField = find.byType(TextFormField).at(3);
          final confirmField = find.byType(TextFormField).at(4);

          await tester.ensureVisible(passwordField);
          await tester.enterText(passwordField, 'Test123456');

          await tester.ensureVisible(confirmField);
          await tester.enterText(confirmField, 'Different123');

          await tester.ensureVisible(find.text('إنشاء الحساب'));
          await tester.tap(find.text('إنشاء الحساب'));
          await tester.pumpAndSettle();

          // Assert
          expect(find.text('كلمتا المرور غير متطابقتين'), findsOneWidget);
        });
  });
}

