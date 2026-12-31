
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/user_model.dart';
import '../../services/auth_service.dart';
import '../../services/doctor_service.dart';
import '../../utils/app_colors.dart';

import 'login_screen.dart';
import '../patient/patient_dashboard.dart';

class AuthGuard extends StatefulWidget {
  final AuthService? authService;
  final DoctorService? doctorService;

  const AuthGuard({
    super.key,
    this.authService,
    this.doctorService,
  });

  @override
  State<AuthGuard> createState() => _AuthGuardState();
}

class _AuthGuardState extends State<AuthGuard> {
  late final AuthService _authService;
  late final Stream<User?> _authStream;

  @override
  void initState() {
    super.initState();
    _authService = widget.authService ?? AuthService();
    _authStream = _authService.authStateChanges;
  }

  Widget _loadingScreen() {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _errorScreen(String message) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message),
            TextButton(
              onPressed: () async {
                await _authService.logout();
              },
              child: const Text('العودة لتسجيل الدخول'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _authStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return _loadingScreen();
        }

        if (snapshot.hasError) {
          return _errorScreen('خطأ في المصادقة');
        }

        if (snapshot.data == null) {
          return LoginScreen(
            authService: _authService,
          );
        }

        return _PatientSession(
          key: ValueKey(snapshot.data!.uid),
          authService: _authService,
          doctorService: widget.doctorService,
        );
      },
    );
  }
}

class _PatientSession extends StatefulWidget {
  final AuthService authService;
  final DoctorService? doctorService;

  const _PatientSession({
    super.key,
    required this.authService,
    this.doctorService,
  });

  @override
  State<_PatientSession> createState() =>
      _PatientSessionState();
}

class _PatientSessionState
    extends State<_PatientSession> {
  late final Future<UserModel?> _userFuture;

  @override
  void initState() {
    super.initState();
    _userFuture = widget.authService.getCurrentUser();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<UserModel?>(
      future: _userFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            ),
          );
        }

        if (snapshot.hasError || snapshot.data == null) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'تعذر الوصول إلى حسابك',
                  ),
                  TextButton(
                    onPressed: () async {
                      await widget.authService.logout();
                    },
                    child: const Text('العودة لتسجيل الدخول'),
                  ),
                ],
              ),
            ),
          );
        }

        return PatientDashboard(
          user: snapshot.data!,
          authService: widget.authService,
          doctorService: widget.doctorService,
        );
      },
    );
  }
}
