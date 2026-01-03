import 'package:app/view/login_screen.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  var isLoading = false.obs;

  String? validateName(String value) {
    if (value.isEmpty) return "Name is required";
    if (value.length < 3) return "Name must be at least 3 characters";
    return null;
  }

  String? validateEmail(String value) {
    if (value.isEmpty) return "Email is required";
    if (!GetUtils.isEmail(value)) return "Enter valid email";
    return null;
  }

  String? validatePassword(String value) {
    if (value.isEmpty) return "Password is required";
    if (value.length < 6) return "Password must be at least 6 characters";
    return null;
  }

  String? validateConfirmPassword(String pass, String confirm) {
    if (confirm.isEmpty) return "Confirm password";
    if (pass != confirm) return "Passwords do not match";
    return null;
  }

  void onRegisterSuccess() {
    Get.snackbar(
      "Success",
      "Registration validation successful",
      snackPosition: SnackPosition.BOTTOM,
    );
    Get.off(() => LoginScreen());
  }
}
