import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rebuy_app/views/login_view.dart';
import '../controllers/signup_controller.dart';

class SignupScreen extends StatelessWidget {
  final signupCtrl = Get.put(SignupController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: ListView(
          children: [
            const SizedBox(height: 60),

            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () => Get.back(),
                ),
                Spacer(),
                Text(
                  "ReBuy",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 30),
            Text(
              "Sign up",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            Text("Sign up with one of the following options"),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 50,
                  width: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[300],
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/google.png',
                      height: 40,
                      width: 40,
                    ),
                  ),
                ),
                Container(
                  height: 50,
                  width: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[300],
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/apple.jpg',
                      height: 40,
                      width: 40,
                    ),
                  ),
                ),
                Container(
                  height: 50,
                  width: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[300],
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/twitter.png',
                      height: 40,
                      width: 40,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),
            Row(
              children: [
                Expanded(child: Divider(thickness: 1, color: Colors.grey)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text("Or"),
                ),
                Expanded(child: Divider(thickness: 1, color: Colors.grey)),
              ],
            ),

            const SizedBox(height: 20),
            _textField("Name", signupCtrl.nameController),
            const SizedBox(height: 15),
            _textField("Email", signupCtrl.emailController),
            const SizedBox(height: 15),
            Obx(
              () => TextField(
                controller: signupCtrl.passwordController,
                obscureText: signupCtrl.isPasswordHidden.value,
                decoration: InputDecoration(
                  hintText: "Password",
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      signupCtrl.isPasswordHidden.value
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: signupCtrl.togglePasswordVisibility,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),
            Obx(
              () => ElevatedButton(
                onPressed: signupCtrl.isLoading.value
                    ? null
                    : signupCtrl.signup,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                ),
                child: signupCtrl.isLoading.value
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text("Create account"),
              ),
            ),

            const SizedBox(height: 20),
            Center(
              child: Text.rich(
                TextSpan(
                  text: "Already have an account? ",
                  children: [
                    TextSpan(
                      text: "Log in",
                      style: TextStyle(color: Colors.redAccent),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => Get.to(() => LoginScreen()),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _textField(
    String hint,
    TextEditingController controller, {
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
