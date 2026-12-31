import 'package:flutter/material.dart';

import '../../models/clinic_model.dart';
import '../../models/doctor_model.dart';
import '../../services/doctor_service.dart';
import '../../utils/app_colors.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/doctor_card.dart';
import '../../widgets/empty_state.dart';
import 'doctor_profile_screen.dart';

const _allSpecialties = 'الكل';

class DoctorSearchScreen extends StatefulWidget {
  final DoctorService doctorService;
  final String? initialSpecialty;

  const DoctorSearchScreen({
    super.key,
    required this.doctorService,
    this.initialSpecialty,
  });

  @override
  State<DoctorSearchScreen> createState() => _DoctorSearchScreenState();
}

class _DoctorSearchScreenState extends State<DoctorSearchScreen> {
  final _controller = TextEditingController();
  final Map<String, Future<ClinicModel?>> _clinicCache = {};
  List<DoctorModel> _doctors = [];
  late String _selectedSpecialty;
  bool _isLoading = true;
  int _searchId = 0;
  String? _error;

  @override
  void initState() {
    super.initState();
    _selectedSpecialty = widget.initialSpecialty ?? _allSpecialties;
    _search('');
  }

  Future<ClinicModel?> _clinicFor(String clinicId) {
    return _clinicCache.putIfAbsent(
      clinicId,
      () => widget.doctorService.getClinic(clinicId),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search(String query) async {
    final searchId = ++_searchId;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final doctors = await widget.doctorService.searchDoctors(query);

      if (!mounted || searchId != _searchId) return;
      setState(() => _doctors = doctors);
    } catch (e) {
      if (!mounted || searchId != _searchId) return;
      setState(() => _error = 'فشل تحميل الأطباء');
    } finally {
      if (mounted && searchId == _searchId) {
        setState(() => _isLoading = false);
      }
    }
  }

  List<DoctorModel> get _filteredDoctors {
    if (_selectedSpecialty == _allSpecialties) return _doctors;
    return _doctors.where((d) => d.specialty == _selectedSpecialty).toList();
  }

  List<String> get _specialties {
    final specialties = _doctors.map((d) => d.specialty).toSet().toList();
    return [_allSpecialties, ...specialties];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: CustomTextField(
            controller: _controller,
            label: 'ابحث بالاسم أو التخصص',
            icon: Icons.search,
            onChanged: _search,
          ),
        ),
        const SizedBox(height: 12),
        if (_doctors.isNotEmpty) _buildSpecialtyFilter(),
        const SizedBox(height: 8),
        Expanded(child: _buildBody()),
      ],
    );
  }

  Widget _buildSpecialtyFilter() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _specialties.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final specialty = _specialties[index];
          final isSelected = specialty == _selectedSpecialty;

          return ChoiceChip(
            label: Text(specialty),
            selected: isSelected,
            onSelected: (_) => setState(() => _selectedSpecialty = specialty),
            selectedColor: AppColors.primary,
            backgroundColor: AppColors.surface,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
            side: const BorderSide(color: AppColors.border),
          );
        },
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return EmptyState(icon: Icons.error_outline, message: _error!);
    }

    final doctors = _filteredDoctors;

    if (doctors.isEmpty) {
      return const EmptyState(
        icon: Icons.search_off,
        message: 'لا يوجد أطباء مطابقون لبحثك.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: doctors.length,
      itemBuilder: (context, index) {
        final doctor = doctors[index];

        return DoctorCard(
          doctor: doctor,
          clinicFuture: _clinicFor(doctor.clinicId),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DoctorProfileScreen(
                doctor: doctor,
                doctorService: widget.doctorService,
              ),
            ),
          ),
        );
      },
    );
  }
}
