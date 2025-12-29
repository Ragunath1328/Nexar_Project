// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color tealColor = const Color(0xFF00796B);

    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,

        // ✅ Added so hamburger icon becomes White
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          "Reports",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              "📊 Reports",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Generate and export various HR reports",
              style: TextStyle(color: Colors.black54, fontSize: 15),
            ),
            const SizedBox(height: 20),

            // Reports Grid
            Wrap(
              spacing: 20,
              runSpacing: 20,
              children: [
                // ---------------- Employee History ----------------
                _reportCard(
                  context,
                  icon: Icons.person_outline,
                  title: "Employee History",
                  subtitle: "Employment records",
                  description:
                      "View employee details, join date, exit date, role history, and reporting manager information.",
                  color: Colors.lightBlue.shade100,
                  onViewReport: () {
                    Navigator.pushNamed(context, '/empHistory');
                  },
                ),

                // ---------------- Payroll Config ----------------
                _reportCard(
                  context,
                  icon: Icons.attach_money_rounded,
                  title: "Payroll Configuration",
                  subtitle: "Salary components",
                  description:
                      "Review salary components, CPF contributions, allowances, and benefits setup for all employees.",
                  color: Colors.green.shade50,
                  onViewReport: () {
                    Navigator.pushNamed(context, '/payrollConfig');
                  },
                ),

                // ---------------- Attendance Report ----------------
                _reportCard(
                  context,
                  icon: Icons.calendar_today_rounded,
                  title: "Attendance Report",
                  subtitle: "Time tracking",
                  description:
                      "Date-wise attendance records with clock-in/out times, work hours, and overtime summary.",
                  color: Colors.cyan.shade50,
                  onViewReport: () {
                    Navigator.pushNamed(context, '/attendanceReport');
                  },
                ),

                // ---------------- Placeholder ----------------
                _comingSoonCard(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Report Card Widget
  Widget _reportCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String description,
    required Color color,
    required VoidCallback onViewReport,
  }) {
    final Color tealColor = const Color(0xFF00796B);

    return Container(
      width: 350,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            // ignore: duplicate_ignore
            // ignore: deprecated_member_use
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            spreadRadius: 2,
            offset: const Offset(2, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon Row
          Row(
            children: [
              CircleAvatar(
                backgroundColor: color,
                radius: 24,
                child: Icon(icon, size: 28, color: tealColor),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            description,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
              height: 1.4,
            ),
          ),

          const SizedBox(height: 18),

          // Buttons
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: onViewReport,
                icon: const Icon(Icons.visibility, color: Colors.white),
                label: const Text(
                  "View Report",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: tealColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                ),
              ),

              const SizedBox(width: 10),

              OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Exporting $title as CSV..."),
                      backgroundColor: tealColor,
                    ),
                  );
                },
                icon: const Icon(Icons.file_download, color: Colors.green),
                label: const Text(
                  "Export CSV",
                  style: TextStyle(color: Colors.green),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.green),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 🔸 Coming Soon Placeholder Box
  Widget _comingSoonCard() {
    return Container(
      width: 350,
      height: 180,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade400,
          style: BorderStyle.solid,
        ),
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade50,
      ),

      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.add_circle_outline, size: 40, color: Colors.black54),
            SizedBox(height: 8),
            Text(
              "More Reports Coming Soon",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 4),
            Text(
              "Additional reports will be added here as needed",
              style: TextStyle(color: Colors.black54, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
