import 'package:flutter/material.dart';

IconData specialtyIcon(String specialty) {
  final s = specialty.trim();

  if (s.contains('أسنان') || s.toLowerCase().contains('dent')) {
    return Icons.mood;
  }
  if (s.contains('أطفال') || s.toLowerCase().contains('pediatric')) {
    return Icons.child_care;
  }
  if (s.contains('باطن') || s.toLowerCase().contains('internal')) {
    return Icons.monitor_heart_outlined;
  }
  if (s.contains('أعصاب') || s.toLowerCase().contains('neuro')) {
    return Icons.psychology_outlined;
  }
  if (s.contains('قلب') || s.toLowerCase().contains('cardio')) {
    return Icons.favorite_outline;
  }
  if (s.contains('جلد') || s.toLowerCase().contains('dermat')) {
    return Icons.face_retouching_natural;
  }
  if (s.contains('عظام') || s.toLowerCase().contains('ortho')) {
    return Icons.accessibility_new;
  }
  if (s.contains('عيون') || s.toLowerCase().contains('ophthalm')) {
    return Icons.remove_red_eye_outlined;
  }

  return Icons.medical_services_outlined;
}
