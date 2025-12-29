// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nexar/routes/app_routes.dart';

import '../providers/employee_profile_provider.dart';

class SideDrawerEmployee extends StatelessWidget {
  const SideDrawerEmployee({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<EmployeeProfileProvider>(context);

    final String empName = profile.profile["full_name"] ?? "Employee";
    final String empCode = profile.profile["employee_code"] ?? "EMP-XXXX";

    return Drawer(
      width: MediaQuery.of(context).size.width * 0.80,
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

              const SizedBox(height: 20),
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

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 HEADER (STATIC + OVERFLOW SAFE)
  Widget _header(String name, String empCode) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: const BorderRadius.only(bottomRight: Radius.circular(30)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, color: Colors.teal.shade700, size: 32),
          ),
          const SizedBox(width: 14),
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
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  empCode,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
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
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          color: Colors.white.withOpacity(0.8),
          fontSize: 13,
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
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white, fontSize: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
