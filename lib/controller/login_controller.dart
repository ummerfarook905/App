import 'package:get/get.dart';

class LoginController extends GetxController {
  var isLoading = false.obs;

  // Error messages
  var emailError = ''.obs;
  var passwordError = ''.obs;

  /// EMAIL VALIDATION
  String? validateEmail(String value) {
    if (value.isEmpty) return "Email is required";
    if (!GetUtils.isEmail(value)) return "Enter a valid email";
    return null;
  }

  /// PASSWORD VALIDATION
  String? validatePassword(String value) {
    if (value.isEmpty) return "Password is required";
    if (value.length < 6) return "Password must be at least 6 characters";
    return null;
  }

  /// LOGIN FUNCTION
  void login(String email, String password) async {
    // Reset errors
    emailError.value = '';
    passwordError.value = '';

    // Validate
    final emailValidation = validateEmail(email);
    final passwordValidation = validatePassword(password);

    if (emailValidation != null) {
      emailError.value = emailValidation;
    }

    if (passwordValidation != null) {
      passwordError.value = passwordValidation;
    }

    if (emailValidation != null || passwordValidation != null) {
      return; // Don't proceed if errors exist
    }

    try {
      isLoading.value = true;

      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));

      // On success
      Get.snackbar("Success", "Login successful",
          snackPosition: SnackPosition.BOTTOM);

    } finally {
      isLoading.value = false;
    }
  }
}
