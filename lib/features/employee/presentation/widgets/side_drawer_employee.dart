// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../routes/app_routes.dart';

import '../../logic/employee_profile_provider.dart';

class SideDrawerEmployee extends StatelessWidget {
  const SideDrawerEmployee({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<EmployeeProfileProvider>(context);

    final String empName = profile.name;
    final String empCode = profile.profile["employee_code"] ?? "EMP-XXXX";

    return Drawer(
      width: 260,
      child: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF009688),
                const Color(0xFF00695C),
                Colors.teal.shade900,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListView(
            physics: const BouncingScrollPhysics(),
            children: [
              _header(empName, empCode),
              _divider(),

              _menuMain(
                context,
                "Dashboard",
                Icons.dashboard_rounded,
                AppRoutes.employeeDashboard,
              ),

              _menuMain(
                context,
                "My Team",
                Icons.groups_rounded,
                AppRoutes.employeeMyTeam,
              ),

              const SizedBox(height: 16),
              _sectionTitle("User"),

              _menuMain(
                context,
                "My Profile",
                Icons.person_rounded,
                AppRoutes.myProfile,
              ),

              _menuMain(
                context,
                "Logout",
                Icons.logout_rounded,
                AppRoutes.login,
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 HEADER (STATIC + OVERFLOW SAFE)
  Widget _header(String name, String empCode) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: const BorderRadius.only(bottomRight: Radius.circular(24)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, color: Colors.teal.shade700, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  empCode,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 SECTION TITLE
  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _divider() {
    return const Divider(color: Colors.white24, thickness: 0.7);
  }

  // 🔹 MENU ITEM
  Widget _menuMain(
    BuildContext context,
    String title,
    IconData icon,
    String route,
  ) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
