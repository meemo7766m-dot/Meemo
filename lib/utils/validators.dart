class Validators {
  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return 'هذا الحقل مطلوب';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'البريد الإلكتروني مطلوب';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'البريد الإلكتروني غير صحيح';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم الهاتف مطلوب';
    }
    if (!RegExp(r'^[0-9]{9,15}$').hasMatch(value.replaceAll('-', ''))) {
      return 'رقم الهاتف غير صحيح';
    }
    return null;
  }

  static String? validatePlateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم اللوحة مطلوب';
    }
    if (value.length < 5) {
      return 'رقم اللوحة غير صحيح';
    }
    return null;
  }

  static String? validateLicenseNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم الرخصة مطلوب';
    }
    if (value.length < 5) {
      return 'رقم الرخصة غير صحيح';
    }
    return null;
  }

  static String? validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'الوصف مطلوب';
    }
    if (value.length < 10) {
      return 'الوصف يجب أن يكون أطول من 10 أحرف';
    }
    return null;
  }
}
