class CreateAccountScreenModel {
  String email = '';
  String password = '';
  String confirmedPassword = '';
  bool inProgress = false;
  bool showPassword = false;

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email cannot be empty';
    }
    // Simple email regex
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password cannot be empty';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }

  void saveEmail(String? value) {
    if (value == null || value.isEmpty) return;
    {
      email = value;
    }
  }

  void savePassword(String? value) {
    if (value == null || value.isEmpty) return;
    {
      password = value;
    }
  }

  void saveConfirmedPassword(String? value) {
    if (value == null || value.isEmpty) return;
    {
      confirmedPassword = value;
    }
  }
}
