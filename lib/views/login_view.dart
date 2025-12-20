import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class LoginView extends StatelessWidget {
  final AuthController authController = Get.find<AuthController>();
  final TextEditingController emailCtrl = TextEditingController(text: "");
  final TextEditingController passCtrl = TextEditingController(text: "");

  LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nyaya-Lite Login")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.gavel, size: 80, color: Colors.blueGrey),
            const SizedBox(height: 30),

            // Email Field
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 15),

            // Password Field with Visibility Toggle
            Obx(
              () => TextField(
                controller: passCtrl,
                // Toggle obscureText based on controller state
                obscureText: !authController.isPasswordVisible.value,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      // Switch icon based on visibility state
                      authController.isPasswordVisible.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      authController.togglePasswordVisibility();
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Login Button
            Obx(
              () => authController.isLoading.value
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () =>
                            authController.login(emailCtrl.text, passCtrl.text),
                        child: const Text("Login"),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
