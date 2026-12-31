import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';
import '../../widgets/specialty_tile.dart';

class SpecialtiesScreen extends StatelessWidget {
  final List<String> specialties;
  final void Function(String specialty) onSelected;

  const SpecialtiesScreen({
    super.key,
    required this.specialties,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('التخصصات الطبية'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 2.4,
        children: [
          for (final specialty in specialties)
            SpecialtyTile(
              label: specialty,
              onTap: () => onSelected(specialty),
            ),
        ],
      ),
    );
  }
}
