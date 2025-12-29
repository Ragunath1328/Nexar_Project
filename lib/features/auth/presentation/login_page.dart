// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../logic/auth_provider.dart';
import '../../employee/logic/employee_dashboard_provider.dart';
import '../../employee/logic/employee_profile_provider.dart';
import '../../manager/logic/profile_provider.dart';
import '../../../routes/app_routes.dart';
import '../../../core/widgets/success_popup.dart';
import '../../../core/widgets/error_popup.dart';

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

      if (!ok) {
        ErrorPopup.show(
          context,
          auth.errorMessage ?? "Invalid username or password",
        );
        return;
      }

      // Success Popup
      SuccessPopup.show(context, "Login Successful");

      final user = auth.user!;
      final role = user.role.toLowerCase();

      try {
        if (role.contains("manager")) {
          managerProfile.setToken(auth.token!);
          if (auth.rawUserData != null) {
            managerProfile.setProfile(auth.rawUserData!);
          }
          await managerProfile.loadManagerProfile();

          if (!mounted) return;
          Navigator.pushReplacementNamed(context, AppRoutes.managerDashboard);
        } else {
          empProfile.saveToken(auth.token!);
          empProfile.setEmployeeId(user.employeeId);
          if (auth.rawUserData != null) {
            empProfile.setProfile(auth.rawUserData!);
          }
          await empProfile.loadProfile();

          if (!mounted) return;
          Navigator.pushReplacementNamed(context, AppRoutes.employeeDashboard);
        }
      } catch (e) {
        debugPrint("Critical navigation error: $e");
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
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 28,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.18),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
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
                        cacheHeight:
                            150, // Optimize memory: decode at 3x display size
                        fit: BoxFit.contain,
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        "NEXAR HRMS",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 4),

                      const Text(
                        "Human Resource Management System",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11, color: Colors.black54),
                      ),

                      const SizedBox(height: 24),

                      _buildTextField(
                        label: "Username",
                        hint: "Enter your username",
                        controller: _usernameController,
                        icon: Icons.person_outline,
                      ),

                      const SizedBox(height: 14),

                      TextFormField(
                        controller: _passwordController,
                        obscureText: !showPassword,
                        validator: (v) =>
                            v!.isEmpty ? "Password cannot be empty" : null,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock_outline, size: 24),
                          suffixIcon: IconButton(
                            icon: Icon(
                              showPassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              size: 22,
                            ),
                            onPressed: () =>
                                setState(() => showPassword = !showPassword),
                          ),
                          labelText: "Password",
                          labelStyle: const TextStyle(fontSize: 14),
                          hintText: "Enter your password",
                          hintStyle: const TextStyle(fontSize: 14),
                          filled: true,
                          fillColor: const Color(0xFFF5F6F7),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: Checkbox(
                              value: rememberMe,
                              activeColor: primary,
                              onChanged: (v) =>
                                  setState(() => rememberMe = v ?? false),
                            ),
                          ),
                          const SizedBox(width: 6),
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

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Consumer<AuthProvider>(
                          builder: (context, auth, _) {
                            return ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primary,
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: auth.isLoading ? null : _login,
                              child: auth.isLoading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      "LOGIN",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.6,
                                        color: Colors.white,
                                      ),
                                    ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 18),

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
        prefixIcon: Icon(icon, size: 24),
        labelText: label,
        labelStyle: const TextStyle(fontSize: 14),
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 14),
        filled: true,
        fillColor: const Color(0xFFF5F6F7),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
