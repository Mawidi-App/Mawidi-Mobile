import 'package:flutter/material.dart';

import '../models/doctor_model.dart';
import '../utils/specialty_icons.dart';

class DoctorAvatar extends StatelessWidget {
  final DoctorModel doctor;
  final double size;
  final Color backgroundColor;
  final Color iconColor;

  const DoctorAvatar({
    super.key,
    required this.doctor,
    required this.size,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      specialtyIcon(doctor.specialty),
      color: iconColor,
      size: size / 2,
    );
    final photoUrl = doctor.photoUrl;

    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: photoUrl == null || photoUrl.isEmpty
          ? icon
          : Image.network(
              photoUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => icon,
            ),
    );
  }
}
