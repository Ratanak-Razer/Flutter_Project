import 'package:flutter/material.dart';
import 'login.dart' show ModernLoginScreen;


class ModernRegisScreen extends StatefulWidget {
  const ModernRegisScreen({super.key});

  @override
  State<ModernRegisScreen> createState() => _ModernRegisScreenState();
}

class _ModernRegisScreenState extends State<ModernRegisScreen> {
  bool _obscurePassword = true;

  // Controllers
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _cfpasswordController = TextEditingController();

  // State variable to hold the error message
  String? _loginError;

  @override
  void dispose() {
    _userController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _cfpasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Row(
          children: [
            // Check if asset exists or wrap in try-catch/placeholder
            Image.asset(
              "assets/img/logo.png",
              width: 30,
              height: 30,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.shop, color: Colors.blue),
            ),
            const SizedBox(width: 10),
            const Text(
              "STRIKE Badminton",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1C1E),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                "WELCOME",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1C1E),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Register to start your account",
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 40),

              // Username Field
              _buildInputField(
                label: "Username",
                icon: Icons.account_box,
                hint: "Enter your username",
                controller: _userController,
                errorText: _loginError,
              ),
              const SizedBox(height: 20),

              // Email Field
              _buildInputField(
                label: "Email Address",
                icon: Icons.email_outlined,
                hint: "example@mail.com",
                controller: _emailController,
                errorText: _loginError,
              ),
              const SizedBox(height: 20),

              // Password Field (Displays the error message)
              _buildInputField(
                label: "Password",
                icon: Icons.lock_outline,
                hint: "Enter your password",
                isPassword: true,
                controller: _passwordController,
                errorText: _loginError,
              ),
              const SizedBox(height: 20),

              _buildInputField(
                label: "Confirm Password",
                icon: Icons.lock_outline,
                hint: "Enter your confirm password",
                isPassword: true,
                controller: _cfpasswordController,
                errorText: _loginError, // Error appears here
              ),
              const SizedBox(height: 30),

              // Login Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 2,
                  ),
                  onPressed: () {
                    String user = _userController.text.trim();
                    String email = _emailController.text.trim();
                    String password = _passwordController.text.trim();
                    String cfpassword = _cfpasswordController.text.trim();

                    setState(() {
                      if (user.isEmpty || email.isEmpty || password.isEmpty || cfpassword.isEmpty) {
                        _loginError = "Please fill in all fields";
                      }
                      else if (user == "Ratanak"&& email == "ratanak@gmail.com" && password == "naknak123" && cfpassword == "$password") {
                        _loginError = null;
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const ModernLoginScreen()),
                        );
                      }
                      else {
                        _loginError = "Invalid data input";
                      }
                    });
                  },
                  child: const Text(
                    "Confirm Register",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey[300])),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text("Or continue with", style: TextStyle(color: Colors.grey[600])),
                  ),
                  Expanded(child: Divider(color: Colors.grey[300])),
                ],
              ),
              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _socialButton(Icons.email, Colors.black),
                  _socialButton(Icons.facebook, Colors.blue),
                  _socialButton(Icons.apple, Colors.black),
                  _socialButton(Icons.discord, Colors.purple),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // Refactored helper to show inline errors
  Widget _buildInputField({
    required String label,
    required IconData icon,
    required String hint,
    required TextEditingController controller,
    bool isPassword = false,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: isPassword ? _obscurePassword : false,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            prefixIcon: Icon(icon, color: Colors.blueAccent),
            suffixIcon: isPassword
                ? IconButton(
              icon: Icon(
                _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: Colors.grey,
              ),
              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
            )
                : null,
            hintText: hint,
            errorText: errorText, // THE MAGIC LINE: Shows text below the box
            contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            // Custom borders to keep your "modern" look while supporting errors
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Color(0xFF007BFF), width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _socialButton(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
      ),
      child: Icon(icon, size: 30, color: color),
    );
  }
}