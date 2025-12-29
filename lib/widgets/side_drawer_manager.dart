// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nexar/routes/app_routes.dart';

class SideDrawerManager extends StatelessWidget {
  const SideDrawerManager({super.key});

  @override
  Widget build(BuildContext context) {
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
              _header(),
              _divider(),

              // ---------------- Dashboard ----------------
              _menuMain(
                context,
                "Dashboard",
                Icons.dashboard_rounded,
                AppRoutes.managerDashboard,
              ),

              // ---------------- Employees ----------------
              _group(
                context,
                icon: Icons.people_alt_rounded,
                title: "Employees",
                items: [
                  _menuSub(
                    context,
                    "Add Employee",
                    Icons.person_add_alt_1_rounded,
                    AppRoutes.addEmployee,
                  ),
                  _menuSub(
                    context,
                    "All Employees",
                    Icons.group_rounded,
                    AppRoutes.allEmployees,
                  ),
                  _dividerThin(),
                  _menuSub(
                    context,
                    "Bulk Upload",
                    Icons.cloud_upload_rounded,
                    AppRoutes.bulkUpload,
                  ),
                ],
              ),

              // ---------------- Attendance ----------------
              _group(
                context,
                icon: Icons.event_available,
                title: "Attendance",
                items: [
                  _menuSub(
                    context,
                    "View Records",
                    Icons.list_alt_rounded,
                    AppRoutes.attendance,
                  ),
                ],
              ),

              // ---------------- Payroll ----------------
              _group(
                context,
                icon: Icons.payments_rounded,
                title: "Payroll",
                items: [
                  _menuSub(
                    context,
                    "Payroll List",
                    Icons.list_rounded,
                    AppRoutes.payrollList,
                  ),
                  _menuSub(
                    context,
                    "Generate Payroll",
                    Icons.calculate_rounded,
                    AppRoutes.generatePayroll,
                  ),
                  _menuSub(
                    context,
                    "Configuration",
                    Icons.tune_rounded,
                    AppRoutes.payrollConfig,
                  ),
                ],
              ),

              // ---------------- Reports ----------------
              _group(
                context,
                icon: Icons.bar_chart_rounded,
                title: "Reports",
                items: [
                  _menuSub(
                    context,
                    "All Reports",
                    Icons.file_copy_rounded,
                    AppRoutes.reports,
                  ),
                  _dividerThin(),
                  _menuSub(
                    context,
                    "Employee History",
                    Icons.history_rounded,
                    AppRoutes.employeeHistory,
                  ),
                  _menuSub(
                    context,
                    "Attendance",
                    Icons.calendar_month_rounded,
                    AppRoutes.attendanceReport,
                  ),
                ],
              ),

              // ---------------- Masters ----------------
              _group(
                context,
                icon: Icons.settings_applications_rounded,
                title: "Masters",
                items: [
                  _menuSub(
                    context,
                    "Tenants",
                    Icons.business_rounded,
                    AppRoutes.tenants,
                  ),
                  _menuSub(
                    context,
                    "Companies",
                    Icons.apartment_rounded,
                    AppRoutes.companies,
                  ),
                  _dividerThin(),
                  _menuSub(
                    context,
                    "Roles",
                    Icons.security_rounded,
                    AppRoutes.roles,
                  ),
                  _menuSub(
                    context,
                    "Departments",
                    Icons.workspaces_rounded,
                    AppRoutes.departments,
                  ),
                  _menuSub(
                    context,
                    "Working Hours",
                    Icons.timer_rounded,
                    AppRoutes.workingHours,
                  ),
                  _menuSub(
                    context,
                    "Work Schedules",
                    Icons.schedule_rounded,
                    AppRoutes.workSchedules,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              _sectionTitle("User"),

              _menuMain(
                context,
                "My Profile",
                Icons.person_rounded,
                AppRoutes.managerProfile,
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

  // ================= HEADER =================
  Widget _header() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: const BorderRadius.only(bottomRight: Radius.circular(28)),
      ),
      child: Row(
        children: const [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.admin_panel_settings_rounded,
              color: Color(0xFF00695C),
              size: 34,
            ),
          ),
          SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "HR Manager",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "MG0001",
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ================= SECTION TITLE =================
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 18, bottom: 8, top: 12),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white.withOpacity(0.85),
          fontSize: 13,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  // ================= MAIN MENU =================
  Widget _menuMain(
    BuildContext context,
    String title,
    IconData icon,
    String route,
  ) {
    return InkWell(
      onTap: () => Navigator.pushReplacementNamed(context, route),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 22),
            const SizedBox(width: 14),
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }

  // ================= SUB MENU =================
  Widget _menuSub(
    BuildContext context,
    String title,
    IconData icon,
    String route,
  ) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: Colors.white70, size: 18),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // ================= GROUP (EXPANSION TILE) =================
  Widget _group(
    BuildContext context, {
    required IconData icon,
    required String title,
    required List<Widget> items,
  }) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 15),
        ),
        iconColor: Colors.white,
        collapsedIconColor: Colors.white70,
        childrenPadding: const EdgeInsets.only(left: 20),
        children: items,
      ),
    );
  }

  // ================= DIVIDERS =================
  Widget _divider() => const Divider(color: Colors.white24, thickness: 1);

  Widget _dividerThin() =>
      const Divider(color: Colors.white24, indent: 20, endIndent: 20);
}
