
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/auth_service.dart';
import '../../utils/app_colors.dart';
import '../../utils/validators.dart';

import '../../widgets/app_logo.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

import 'login_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final AuthService? authService;

  const ForgotPasswordScreen({
    super.key,
    this.authService,
  });

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  late final AuthService _authService;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _authService = widget.authService ?? AuthService();
  }

  // Send Password Reset Email
  Future<void> _resetPassword() async {
    if (_isLoading ||
        !_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _authService.sendPasswordResetEmail(
        _emailController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'إذا كان هناك حساب مرتبط بهذا البريد، '
                'فسيصلك رابط لإعادة تعيين كلمة المرور.',
          ),
          backgroundColor: AppColors.success,
        ),
      );

    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      String message =
          'تعذر إرسال بريد إعادة التعيين. حاول مرة أخرى.';

      if (e.code == 'network-request-failed') {
        message = 'يرجى التحقق من اتصال الإنترنت';
      } else if (e.code == 'too-many-requests') {
        message = 'محاولات كثيرة جداً. حاول لاحقاً.';
      }

      _showError(message);

    } catch (e) {
      if (!mounted) return;
      _showError('حدث خطأ ما. حاول مرة أخرى.');

    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // Show Error
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
      ),
    );
  }

  // Back to Login
  void _backToLogin() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => LoginScreen(
            authService: _authService,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.stretch,

                children: [

                  // App Logo
                  const AppLogo(),

                  const SizedBox(height: 24),

                  const Text(
                    'نسيت كلمة المرور؟',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'أدخل بريدك الإلكتروني وسنرسل لك '
                        'رابطاً لإعادة تعيين كلمة المرور.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Email Field
                  CustomTextField(
                    controller: _emailController,
                    label: 'البريد الإلكتروني',
                    icon: Icons.email_outlined,
                    keyboardType:
                    TextInputType.emailAddress,
                    validator: Validators.email,
                  ),

                  const SizedBox(height: 24),

                  // Reset Password Button
                  CustomButton(
                    text: 'إرسال رابط إعادة التعيين',
                    onPressed: _resetPassword,
                    isLoading: _isLoading,
                  ),

                  const SizedBox(height: 20),

                  // Back to Login
                  TextButton(
                    onPressed:
                    _isLoading ? null : _backToLogin,
                    child: const Text(
                      'العودة لتسجيل الدخول',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
