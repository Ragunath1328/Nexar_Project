// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class ReportPayrollConfigurationPage extends StatelessWidget {
  const ReportPayrollConfigurationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color tealColor = const Color(0xFF00796B);

    // 🔸 Empty list for demonstration (backend later)
    final List<Map<String, String>> payrollConfigs = [];

    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,

        // 🔥 White 3-bar/hamburger drawer icon
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          "Payroll Configuration Report",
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

          // Export Button
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Payroll Configuration Report exported as CSV",
                    ),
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

      // ================= BODY =================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumb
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
                  "Payroll Configuration",
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Heading
            Row(
              children: [
                Icon(Icons.attach_money, color: tealColor, size: 28),
                const SizedBox(width: 8),
                Text(
                  "Payroll Configuration Report",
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
              "Salary components and CPF contributions",
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),

            // ================= TABLE CARD =================
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: payrollConfigs.isEmpty
                    ? Container(
                        width: MediaQuery.of(context).size.width,
                        padding: const EdgeInsets.symmetric(
                          vertical: 40,
                          horizontal: 20,
                        ),
                        color: Colors.grey.shade100,
                        child: Column(
                          children: const [
                            Icon(
                              Icons.folder_open,
                              color: Colors.grey,
                              size: 48,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "No payroll configurations found",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      )
                    : DataTable(
                        headingRowColor: WidgetStateProperty.all(
                          Colors.grey.shade100,
                        ),
                        columns: const [
                          DataColumn(label: Text("Employee ID")),
                          DataColumn(label: Text("Name")),
                          DataColumn(label: Text("Basic Salary")),
                          DataColumn(label: Text("Allowances")),
                          DataColumn(label: Text("Employer CPF")),
                          DataColumn(label: Text("Employee CPF")),
                          DataColumn(label: Text("Gross Salary")),
                          DataColumn(label: Text("Net Salary")),
                          DataColumn(label: Text("Remarks")),
                        ],
                        rows: payrollConfigs.map((emp) {
                          return DataRow(
                            cells: [
                              DataCell(Text(emp['id'] ?? '')),
                              DataCell(Text(emp['name'] ?? '')),
                              DataCell(Text(emp['basic'] ?? '')),
                              DataCell(Text(emp['allowances'] ?? '')),
                              DataCell(Text(emp['cpfEmployer'] ?? '')),
                              DataCell(Text(emp['cpfEmployee'] ?? '')),
                              DataCell(Text(emp['gross'] ?? '')),
                              DataCell(Text(emp['net'] ?? '')),
                              DataCell(Text(emp['remarks'] ?? '')),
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
}
