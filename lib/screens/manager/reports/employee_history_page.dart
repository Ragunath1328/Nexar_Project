// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class EmployeeHistoryPage extends StatelessWidget {
  const EmployeeHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color tealColor = const Color(0xFF00796B);

    // Empty list for now (ready for backend API data)
    final List<Map<String, String>> employees = [];

    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,

        // 🔥 Drawer menu icon to WHITE
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          "Employee History Report",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          // Back Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white),
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.arrow_back),
              label: const Text("Back to Reports"),
            ),
          ),

          // Export CSV Button
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Exported as CSV successfully!"),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: tealColor,
              ),
              icon: const Icon(Icons.file_download),
              label: const Text("Export CSV"),
            ),
          ),
        ],
      ),

      // ---------- BODY ----------
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumb Navigation
            Row(
              children: const [
                Icon(Icons.dashboard, color: Colors.teal, size: 18),
                SizedBox(width: 6),
                Text(
                  "Dashboard",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 16),
                Text("Reports", style: TextStyle(color: Colors.black54)),
                Icon(Icons.chevron_right, size: 16),
                Text(
                  "Employee History",
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Page Title
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.people_alt, color: tealColor, size: 28),
                const SizedBox(width: 8),
                Text(
                  "Employee History Report",
                  style: TextStyle(
                    color: tealColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),
            const Text(
              "Employment records and history",
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 20),

            // Table Card
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),

              child: employees.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(
                        child: Text(
                          "No employee history records available.",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columnSpacing: 24,
                        headingRowColor: WidgetStateProperty.all(
                          Colors.grey.shade100,
                        ),

                        columns: const [
                          DataColumn(label: Text("Employee ID")),
                          DataColumn(label: Text("Name")),
                          DataColumn(label: Text("Email")),
                          DataColumn(label: Text("Department")),
                          DataColumn(label: Text("Position")),
                          DataColumn(label: Text("Hire Date")),
                          DataColumn(label: Text("Termination Date")),
                          DataColumn(label: Text("Manager")),
                          DataColumn(label: Text("Status")),
                        ],

                        rows: employees.map((emp) {
                          return DataRow(
                            color: WidgetStateProperty.resolveWith<Color?>((
                              Set<WidgetState> states,
                            ) {
                              return employees.indexOf(emp) % 2 == 0
                                  ? Colors.white
                                  : Colors.grey.shade50;
                            }),
                            cells: [
                              DataCell(Text(emp['id'] ?? '')),
                              DataCell(
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 18,
                                      backgroundColor: tealColor.withOpacity(
                                        0.1,
                                      ),
                                      child: Text(
                                        emp['name']?.isNotEmpty == true
                                            ? emp['name']![0].toUpperCase()
                                            : '?',
                                        style: TextStyle(
                                          color: tealColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Flexible(
                                      child: Text(
                                        emp['name'] ?? '',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              DataCell(Text(emp['email'] ?? '')),
                              DataCell(Text(emp['department'] ?? '')),
                              DataCell(Text(emp['position'] ?? '')),
                              DataCell(Text(emp['hireDate'] ?? '')),
                              DataCell(_statusBadge(emp['termination'] ?? '')),
                              DataCell(Text(emp['manager'] ?? '')),
                              DataCell(_statusBadge(emp['status'] ?? '')),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- STATUS BADGE ----------
  Widget _statusBadge(String status) {
    final bool isActive = status.toUpperCase() == "ACTIVE";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? Colors.green.shade700 : Colors.red.shade600,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.isEmpty ? "N/A" : status,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}
