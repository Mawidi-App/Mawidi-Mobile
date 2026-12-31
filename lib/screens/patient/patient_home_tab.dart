import 'package:flutter/material.dart';

import '../../models/clinic_model.dart';
import '../../models/doctor_model.dart';
import '../../models/user_model.dart';
import '../../services/doctor_service.dart';
import '../../utils/app_colors.dart';
import '../../widgets/doctor_card.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/gradient_header.dart';
import '../../widgets/specialty_tile.dart';
import 'doctor_profile_screen.dart';
import 'specialties_screen.dart';

class PatientHomeTab extends StatefulWidget {
  final UserModel user;
  final DoctorService doctorService;
  final void Function(String? specialty) onFindDoctor;

  const PatientHomeTab({
    super.key,
    required this.user,
    required this.doctorService,
    required this.onFindDoctor,
  });

  @override
  State<PatientHomeTab> createState() => _PatientHomeTabState();
}

class _PatientHomeTabState extends State<PatientHomeTab> {
  List<DoctorModel> _doctors = [];
  final Map<String, Future<ClinicModel?>> _clinicCache = {};
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<ClinicModel?> _clinicFor(String clinicId) {
    return _clinicCache.putIfAbsent(
      clinicId,
      () => widget.doctorService.getClinic(clinicId),
    );
  }

  void _openSpecialties() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SpecialtiesScreen(
          specialties: _specialties,
          onSelected: (specialty) {
            Navigator.pop(context);
            widget.onFindDoctor(specialty);
          },
        ),
      ),
    );
  }

  void _openDoctor(DoctorModel doctor) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DoctorProfileScreen(
          doctor: doctor,
          doctorService: widget.doctorService,
        ),
      ),
    );
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final doctors = await widget.doctorService.searchDoctors('');
      if (!mounted) return;
      setState(() => _doctors = doctors);
    } catch (e) {
      if (!mounted) return;
      setState(() => _hasError = true);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  List<String> get _specialties =>
      _doctors.map((d) => d.specialty).toSet().toList();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        GradientHeader(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'أهلاً، ${widget.user.name}!',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'احجز موعدك الطبي بثقة',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 16),
              Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: () => widget.onFindDoctor(null),
                  borderRadius: BorderRadius.circular(16),
                  child: const Padding(
                    padding: EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: AppColors.textSecondary),
                        SizedBox(width: 10),
                        Text(
                          'ابحث باسم الطبيب أو التخصص',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (!_isLoading && _specialties.isNotEmpty) ...[
          _SectionHeader(
            title: 'التخصصات الطبية',
            actionLabel: 'عرض الكل',
            onAction: _openSpecialties,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 2.4,
              children: [
                for (final specialty in _specialties.take(4))
                  SpecialtyTile(
                    label: specialty,
                    onTap: () => widget.onFindDoctor(specialty),
                  ),
              ],
            ),
          ),
        ],
        _SectionHeader(
          title: 'الأطباء المتاحون',
          actionLabel: 'المزيد',
          onAction: () => widget.onFindDoctor(null),
        ),
        if (_isLoading)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_hasError) ...[
          const EmptyState(
            icon: Icons.error_outline,
            message: 'فشل تحميل الأطباء',
          ),
          Center(
            child: TextButton(
              onPressed: _load,
              child: const Text('إعادة المحاولة'),
            ),
          ),
        ] else if (_doctors.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 16, bottom: 32),
            child: EmptyState(
              icon: Icons.medical_services_outlined,
              message: 'لا يوجد أطباء متاحون حالياً.',
            ),
          )
        else
          for (final doctor in _doctors.take(3))
            DoctorCard(
              doctor: doctor,
              clinicFuture: _clinicFor(doctor.clinicId),
              onTap: () => _openDoctor(doctor),
            ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          TextButton(
            onPressed: onAction,
            child: Text(actionLabel),
          ),
        ],
      ),
    );
  }
}
