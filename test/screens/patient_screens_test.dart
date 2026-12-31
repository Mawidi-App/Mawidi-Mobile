import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mawidi_mobile/models/appointment_slot_model.dart';
import 'package:mawidi_mobile/models/clinic_model.dart';
import 'package:mawidi_mobile/models/doctor_model.dart';
import 'package:mawidi_mobile/models/user_model.dart';
import 'package:mawidi_mobile/screens/patient/doctor_profile_screen.dart';
import 'package:mawidi_mobile/screens/patient/patient_home_tab.dart';
import 'package:mawidi_mobile/screens/patient/patient_profile_tab.dart';
import 'package:mawidi_mobile/screens/patient/specialties_screen.dart';
import 'package:mawidi_mobile/services/auth_service.dart';
import 'package:mawidi_mobile/services/doctor_service.dart';

const _doctor = DoctorModel(
  id: 'doc1',
  clinicId: 'clinic1',
  name: 'أحمد خليل',
  specialty: 'قلب',
  consultationFee: 50,
  isActive: true,
);

final _user = UserModel(
  uid: 'u1',
  name: 'مريض',
  email: 'a.very.long.email.address.for.testing.purposes@example.com',
  phone: '0590000000',
  role: 'patient',
  isActive: true,
);

class _FakeDoctorService extends DoctorService {
  final bool failSearch;

  _FakeDoctorService({this.failSearch = false})
      : super(firestore: FakeFirebaseFirestore());

  @override
  Future<List<DoctorModel>> searchDoctors(String query) async {
    if (failSearch) throw Exception('network');
    return [_doctor];
  }

  @override
  Future<ClinicModel?> getClinic(String clinicId) async =>
      throw Exception('permission-denied');

  @override
  Future<List<AppointmentSlotModel>> getAvailableSlots(
    String doctorId, {
    DateTime? now,
  }) async => const [
    AppointmentSlotModel(
      id: 's1',
      doctorId: 'doc1',
      date: '2099-01-01',
      startTime: '09:00',
      endTime: '09:30',
      isAvailable: true,
      isBooked: false,
    ),
  ];
}

Widget _wrap(Widget child) => MaterialApp(
  home: Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(body: child),
  ),
);

Widget _home(DoctorService service) => _wrap(
  PatientHomeTab(user: _user, doctorService: service, onFindDoctor: (_) {}),
);

void main() {
  testWidgets('Doctor profile shows slots when the clinic is unreadable', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        DoctorProfileScreen(
          doctor: _doctor,
          doctorService: _FakeDoctorService(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('2099-01-01  09:00'), findsOneWidget);
    expect(find.text('معلومات العيادة غير متوفرة'), findsOneWidget);
  });

  testWidgets('Home tab shows an error with retry when loading fails', (
    tester,
  ) async {
    await tester.pumpWidget(_home(_FakeDoctorService(failSearch: true)));
    await tester.pumpAndSettle();

    expect(find.text('إعادة المحاولة'), findsOneWidget);
  });

  testWidgets('Home doctor card opens the doctor profile', (tester) async {
    await tester.pumpWidget(_home(_FakeDoctorService()));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('عرض المواعيد'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('عرض المواعيد'));
    await tester.pumpAndSettle();

    expect(find.byType(DoctorProfileScreen), findsOneWidget);
  });

  testWidgets('View all opens specialties and returns the chosen one', (
    tester,
  ) async {
    String? chosen;
    await tester.pumpWidget(
      _wrap(
        PatientHomeTab(
          user: _user,
          doctorService: _FakeDoctorService(),
          onFindDoctor: (specialty) => chosen = specialty,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('عرض الكل'));
    await tester.pumpAndSettle();
    expect(find.byType(SpecialtiesScreen), findsOneWidget);

    await tester.tap(find.text('قلب'));
    await tester.pumpAndSettle();
    expect(find.byType(SpecialtiesScreen), findsNothing);
    expect(chosen, 'قلب');
  });

  testWidgets('Profile tab fits a long email on a narrow screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _wrap(
        PatientProfileTab(
          user: _user,
          authService: AuthService(
            auth: MockFirebaseAuth(),
            firestore: FakeFirebaseFirestore(),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
