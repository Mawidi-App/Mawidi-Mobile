import 'package:flutter/material.dart';

import '../../models/user_model.dart';
import '../../services/auth_service.dart';
import '../../services/doctor_service.dart';
import '../../utils/app_colors.dart';
import '../../widgets/app_bottom_nav.dart';
import 'doctor_search_screen.dart';
import 'patient_appointments_tab.dart';
import 'patient_home_tab.dart';
import 'patient_profile_tab.dart';

class PatientDashboard extends StatefulWidget {
  final UserModel user;
  final AuthService authService;
  final DoctorService? doctorService;

  const PatientDashboard({
    super.key,
    required this.user,
    required this.authService,
    this.doctorService,
  });

  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> {
  late final DoctorService _doctorService =
      widget.doctorService ?? DoctorService();
  int _tabIndex = 0;
  String? _specialtyFilter;

  void _goToDoctorsTab([String? specialty]) {
    setState(() {
      _specialtyFilter = specialty;
      _tabIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      PatientHomeTab(
        user: widget.user,
        doctorService: _doctorService,
        onFindDoctor: _goToDoctorsTab,
      ),
      DoctorSearchScreen(
        key: ValueKey(_specialtyFilter),
        doctorService: _doctorService,
        initialSpecialty: _specialtyFilter,
      ),
      PatientAppointmentsTab(onBrowseDoctors: () => _goToDoctorsTab()),
      PatientProfileTab(user: widget.user, authService: widget.authService),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _tabIndex, children: tabs),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _tabIndex,
        onTap: (index) => setState(() {
          _specialtyFilter = null;
          _tabIndex = index;
        }),
      ),
    );
  }
}
