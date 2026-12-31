import 'package:flutter/material.dart';

import '../../models/appointment_slot_model.dart';
import '../../models/clinic_model.dart';
import '../../models/doctor_model.dart';
import '../../services/doctor_service.dart';
import '../../utils/app_colors.dart';
import '../../widgets/doctor_avatar.dart';
import '../../widgets/empty_state.dart';

class DoctorProfileScreen extends StatefulWidget {
  final DoctorModel doctor;
  final DoctorService doctorService;

  const DoctorProfileScreen({
    super.key,
    required this.doctor,
    required this.doctorService,
  });

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  ClinicModel? _clinic;
  List<AppointmentSlotModel> _slots = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // Clinic details are optional: a failure here must not hide the slots.
  Future<ClinicModel?> _loadClinic() async {
    try {
      return await widget.doctorService.getClinic(widget.doctor.clinicId);
    } catch (_) {
      return null;
    }
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final clinic = await _loadClinic();
      final slots = await widget.doctorService.getAvailableSlots(widget.doctor.id);

      if (!mounted) return;
      setState(() {
        _clinic = clinic;
        _slots = slots;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = 'تعذر تحميل بيانات الطبيب. حاول مرة أخرى.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('ملف الطبيب'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      EmptyState(icon: Icons.error_outline, message: _error!),
                      const SizedBox(height: 12),
                      TextButton(onPressed: _load, child: const Text('إعادة المحاولة')),
                    ],
                  ),
                )
              : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildHeaderCard(),
                const SizedBox(height: 16),
                _buildLocationCard(),
                const SizedBox(height: 16),
                const Text(
                  'المواعيد المتاحة',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                _buildSlots(),
              ],
            ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          DoctorAvatar(
            doctor: widget.doctor,
            size: 88,
            backgroundColor: Colors.white24,
            iconColor: Colors.white,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.doctor.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    widget.doctor.specialty,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'رسوم الكشف: ${widget.doctor.consultationFee.toStringAsFixed(0)} شيكل',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.primaryLight,
            child: Icon(Icons.location_on_outlined, color: AppColors.primary, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _clinic?.address ?? 'معلومات العيادة غير متوفرة',
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlots() {
    if (_slots.isEmpty) {
      return const EmptyState(
        icon: Icons.event_busy,
        message: 'لا توجد مواعيد متاحة حالياً.',
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _slots.map((slot) {
        return Chip(
          avatar: const Icon(Icons.access_time, size: 16, color: AppColors.primaryDark),
          backgroundColor: AppColors.primaryLight,
          label: Text('${slot.date}  ${slot.startTime}'),
          labelStyle: const TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            side: BorderSide.none,
          ),
        );
      }).toList(),
    );
  }
}
