import 'package:flutter/material.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/gradient_header.dart';
import '../../utils/app_colors.dart';

class PatientAppointmentsTab extends StatelessWidget {
  final VoidCallback onBrowseDoctors;

  const PatientAppointmentsTab({super.key, required this.onBrowseDoctors});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const GradientHeader(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Text(
              'مواعيدي',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const EmptyState(
                  icon: Icons.calendar_month_outlined,
                  message: 'لا توجد مواعيد بعد.\nمواعيدك المحجوزة ستظهر هنا',
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: onBrowseDoctors,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryDark,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('تصفح العيادات'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
