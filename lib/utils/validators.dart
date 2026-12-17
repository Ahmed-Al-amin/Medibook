import '../variant.dart';

String? validatePatientName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Enter the patient name';
  }
  return null;
}

String? validatePhone(String? value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) {
    return 'Enter a phone number';
  }
  if (!RegExp(r'^\d{11}$').hasMatch(trimmed) ||
      !trimmed.startsWith(phonePrefix)) {
    return 'Phone must be 11 digits starting with $phonePrefix';
  }
  return null;
}

String? validateDate(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Choose a date';
  }
  return null;
}

String? validateTime(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Choose a time';
  }
  return null;
}
