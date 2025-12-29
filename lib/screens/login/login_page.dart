// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/error_popup.dart';
import '../../core/widgets/success_popup.dart';
import '../../providers/auth_provider.dart';
import '../../providers/employee_dashboard_provider.dart';
import '../../providers/employee_profile_provider.dart';
import '../../providers/profile_provider.dart';
import '../../routes/app_routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool rememberMe = false;
  bool showPassword = false;

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // ============================================================
  // LOGIN
  // ============================================================
  Future<void> _login() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    final managerProfile = Provider.of<ProfileProvider>(context, listen: false);
    final empDash = Provider.of<EmployeeDashboardProvider>(
      context,
      listen: false,
    );
    final empProfile = Provider.of<EmployeeProfileProvider>(
      context,
      listen: false,
    );

    auth.attachEmployeeDashboard(empDash);
    auth.attachEmployeeProfile(empProfile);
    auth.attachManagerProfile(managerProfile);

    if (_formKey.currentState!.validate()) {
      final ok = await auth.login(
        _usernameController.text.trim(),
        _passwordController.text.trim(),
      );

      if (!mounted) return;

      if (!ok) {
        ErrorPopup.show(context, "Invalid username or password");
        return;
      }

      SuccessPopup.show(context, "Login Successful");

      final user = auth.user!;
      final role = user.role.toLowerCase();

      // Small delay to let the user see the popup before navigation (optional but good UX)
      await Future.delayed(const Duration(milliseconds: 1000));
      if (!mounted) return;

      if (role.contains("manager")) {
        managerProfile.setToken(auth.token!);
        await managerProfile.loadManagerProfile();
        Navigator.pushReplacementNamed(context, AppRoutes.managerDashboard);
      } else {
        empProfile.saveToken(auth.token!);
        empProfile.setEmployeeId(user.employeeId);
        await empProfile.loadProfile();
        Navigator.pushReplacementNamed(context, AppRoutes.employeeDashboard);
      }
    }
  }

  // ============================================================
  // UI
  // ============================================================
  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFF00796B);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0FCCC8), Color(0xFF00796B), Color(0xFF005B52)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 36,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.18),
                      blurRadius: 22,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // ====================================================
                      // LOGO
                      // ====================================================
                      Image.asset(
                        "assets/icon/nexar_icon.png",
                        height: 70,
                        fit: BoxFit.contain,
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "NEXAR HRMS",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        "Human Resource Management System",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: Colors.black54),
                      ),

                      const SizedBox(height: 32),

                      _buildTextField(
                        label: "Username",
                        hint: "Enter your username",
                        controller: _usernameController,
                        icon: Icons.person_outline,
                      ),

                      const SizedBox(height: 18),

                      TextFormField(
                        controller: _passwordController,
                        obscureText: !showPassword,
                        validator: (v) =>
                            v!.isEmpty ? "Password cannot be empty" : null,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              showPassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () =>
                                setState(() => showPassword = !showPassword),
                          ),
                          labelText: "Password",
                          hintText: "Enter your password",
                          filled: true,
                          fillColor: const Color(0xFFF5F6F7),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      Row(
                        children: [
                          Checkbox(
                            value: rememberMe,
                            activeColor: primary,
                            onChanged: (v) =>
                                setState(() => rememberMe = v ?? false),
                          ),
                          const Expanded(
                            child: Text(
                              "Remember me",
                              style: TextStyle(fontSize: 13),
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              "Forgot password?",
                              style: TextStyle(
                                color: primary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 26),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: Consumer<AuthProvider>(
                          builder: (context, auth, _) {
                            return ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primary,
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: auth.isLoading ? null : _login,
                              child: auth.isLoading
                                  ? const CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    )
                                  : const Text(
                                      "LOGIN",
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.8,
                                        color: Colors.white,
                                      ),
                                    ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        "© Noltrion Technologies",
                        style: TextStyle(fontSize: 12, color: Colors.black45),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // COMMON FIELD
  // ============================================================
  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return TextFormField(
      controller: controller,
      validator: (v) => v!.isEmpty ? "$label cannot be empty" : null,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF5F6F7),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
