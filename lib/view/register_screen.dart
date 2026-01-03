import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/register_controller.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final RegisterController controller =
      Get.put(RegisterController());

  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

  final RxBool autoValidate = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Register"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Obx(
          () => Form(
            key: _formKey,
            autovalidateMode: autoValidate.value
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            child: Column(
              children: [
                _field(
                  controller: nameCtrl,
                  label: "Name",
                  icon: Icons.person,
                  validator: (v) => controller.validateName(v!),
                ),
                const SizedBox(height: 15),

                _field(
                  controller: emailCtrl,
                  label: "Email",
                  icon: Icons.email,
                  validator: (v) => controller.validateEmail(v!),
                ),
                const SizedBox(height: 15),

                _field(
                  controller: passCtrl,
                  label: "Password",
                  icon: Icons.lock,
                  obscure: true,
                  validator: (v) => controller.validatePassword(v!),
                ),
                const SizedBox(height: 15),

                _field(
                  controller: confirmCtrl,
                  label: "Confirm Password",
                  icon: Icons.lock_outline,
                  obscure: true,
                  validator: (v) => controller.validateConfirmPassword(
                    passCtrl.text,
                    v!,
                  ),
                ),
                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      autoValidate.value = true;

                      if (_formKey.currentState!.validate()) {
                        controller.onRegisterSuccess();
                      }
                    },
                    child: const Text("REGISTER"),
                  ),
                ),

                const SizedBox(height: 20),

                GestureDetector(
                  onTap: () => Get.back(),
                  child: const Text(
                    "Back to Login",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        errorStyle: const TextStyle(
          color: Colors.red,
          fontSize: 13,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
