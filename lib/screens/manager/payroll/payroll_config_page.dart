// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class PayrollConfigPage extends StatefulWidget {
  const PayrollConfigPage({super.key});

  @override
  State<PayrollConfigPage> createState() => _PayrollConfigPageState();
}

class _PayrollConfigPageState extends State<PayrollConfigPage> {
  final Color tealColor = const Color(0xFF00796B);
  final TextEditingController _searchController = TextEditingController();

  // Empty list for backend integration
  List<Map<String, dynamic>> employees = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,

        // 🔥 Drawer Hamburger Icon → WHITE
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          "Payroll Configuration",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white),
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.arrow_back),
              label: const Text("Back to Payroll"),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ----------------------------------------------------
            // BREADCRUMB
            // ----------------------------------------------------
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
                Text("Payroll", style: TextStyle(color: Colors.black54)),
                Icon(Icons.chevron_right, size: 16),
                Text("Configuration", style: TextStyle(color: Colors.black54)),
              ],
            ),

            const SizedBox(height: 16),

            // ----------------------------------------------------
            // SEARCH BAR
            // ----------------------------------------------------
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: "Search by employee name or ID...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Search feature coming soon..."),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: tealColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                  ),
                  icon: const Icon(Icons.search, color: Colors.white),
                  label: const Text(
                    "Search",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ----------------------------------------------------
            // EMPLOYEE SALARY CONFIG TABLE
            // ----------------------------------------------------
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: tealColor.withOpacity(0.1),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(10),
                      ),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.table_chart, color: Colors.teal),
                        SizedBox(width: 8),
                        Text(
                          "Employee Salary Configuration",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // If empty → placeholder message
                  employees.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.all(40),
                          child: Center(
                            child: Text(
                              "No employee salary configuration data found.",
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        )
                      :
                        // Otherwise → show table
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DataTable(
                            headingRowColor: WidgetStateProperty.all(
                              Colors.grey.shade100,
                            ),
                            columnSpacing: 20,
                            columns: const [
                              DataColumn(label: Text("Employee ID")),
                              DataColumn(label: Text("Employee Name")),
                              DataColumn(label: Text("Base Salary")),
                              DataColumn(label: Text("Transport Allow.")),
                              DataColumn(label: Text("Housing Allow.")),
                              DataColumn(label: Text("Meal Allow.")),
                              DataColumn(label: Text("Other Allow.")),
                              DataColumn(label: Text("Levy Allow.")),
                              DataColumn(label: Text("OT Rate/Hour")),
                              DataColumn(label: Text("Employer CPF")),
                              DataColumn(label: Text("Employee CPF")),
                              DataColumn(label: Text("Net Salary")),
                              DataColumn(label: Text("Remarks")),
                              DataColumn(label: Text("Actions")),
                            ],
                            rows: employees.map((emp) {
                              return DataRow(
                                cells: [
                                  DataCell(Text(emp["id"] ?? '')),
                                  DataCell(
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          emp["name"] ?? '',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          emp["role"] ?? '',
                                          style: const TextStyle(
                                            color: Colors.black54,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  _salaryField(emp, "baseSalary"),
                                  _salaryField(emp, "transport"),
                                  _salaryField(emp, "housing"),
                                  _salaryField(emp, "meal"),
                                  _salaryField(emp, "other"),
                                  _salaryField(emp, "levy"),

                                  DataCell(
                                    Text(
                                      emp["otRate"] ?? "Default",
                                      style: const TextStyle(
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ),

                                  _salaryField(emp, "employerCPF"),
                                  _salaryField(emp, "employeeCPF"),
                                  _salaryField(emp, "netSalary"),

                                  DataCell(Text(emp["remarks"] ?? "")),

                                  DataCell(
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.edit,
                                            color: Colors.teal,
                                          ),
                                          onPressed: () {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  "Editing ${emp["name"]}",
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.account_balance,
                                            color: Colors.blue,
                                          ),
                                          onPressed: () {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  "Bank details for ${emp["id"]}",
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------
  // SALARY DATA EDIT FIELD
  // ----------------------------------------------------
  DataCell _salaryField(Map<String, dynamic> emp, String key) {
    return DataCell(
      SizedBox(
        width: 90,
        child: TextFormField(
          initialValue: emp[key]?.toString() ?? "0.00",
          textAlign: TextAlign.center,
          decoration: const InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 6),
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            setState(() {
              emp[key] = double.tryParse(value) ?? 0.0;
            });
          },
        ),
      ),
    );
  }
}
