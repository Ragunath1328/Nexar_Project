// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class GeneratePayrollPage extends StatefulWidget {
  const GeneratePayrollPage({super.key});

  @override
  State<GeneratePayrollPage> createState() => _GeneratePayrollPageState();
}

class _GeneratePayrollPageState extends State<GeneratePayrollPage> {
  final Color tealColor = const Color(0xFF00796B);

  String? selectedCompany;
  String selectedMonth = "November";
  String selectedYear = "2025";
  bool selectAll = false;
  double totalNetPayroll = 0.00;

  final List<Map<String, dynamic>> employeeData = [];

  void _loadEmployeeData() {
    setState(() {
      employeeData.clear();
      employeeData.addAll([
        {
          'name': 'Sashikumar Asogan',
          'id': 'AKSL001',
          'base': 1500,
          'transport': 100,
          'housing': 200,
          'meal': 80,
          'other': 20,
          'levy': 0,
          'otHours': 5,
          'otAmount': 75,
          'attDays': 25,
          'absentDays': 1,
          'lopDays': 0,
          'calendar': 26,
          'deductions': 50,
          'selected': false,
        },
        {
          'name': 'Ram kumar Murugasu',
          'id': 'AKSL003',
          'base': 1600,
          'transport': 120,
          'housing': 250,
          'meal': 100,
          'other': 40,
          'levy': 0,
          'otHours': 3,
          'otAmount': 45,
          'attDays': 24,
          'absentDays': 2,
          'lopDays': 0,
          'calendar': 26,
          'deductions': 60,
          'selected': false,
        },
      ]);

      totalNetPayroll = 0;
      selectAll = false;
    });
  }

  void _toggleSelectAll(bool? value) {
    setState(() {
      selectAll = value ?? false;
      for (var emp in employeeData) {
        emp['selected'] = selectAll;
      }
      _calculateTotal();
    });
  }

  void _toggleEmployeeSelection(int index, bool? value) {
    setState(() {
      employeeData[index]['selected'] = value ?? false;
      _calculateTotal();
    });
  }

  void _calculateTotal() {
    totalNetPayroll = employeeData.where((emp) => emp['selected']).fold(0.0, (
      sum,
      emp,
    ) {
      double net =
          emp['base'] +
          emp['transport'] +
          emp['housing'] +
          emp['meal'] +
          emp['other'] +
          emp['otAmount'] -
          emp['deductions'];
      return sum + net;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,

        // 🔥 Drawer icon color (3-bar menu) changed to WHITE
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          "Generate Payroll",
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
            // ----------------------------------------------------------
            // BREADCRUMB
            // ----------------------------------------------------------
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
                Text("Generate", style: TextStyle(color: Colors.black54)),
              ],
            ),

            const SizedBox(height: 16),

            // ----------------------------------------------------------
            // PAYROLL FILTER SECTION
            // ----------------------------------------------------------
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    // SELECT COMPANY
                    SizedBox(
                      width: 220,
                      child: DropdownButtonFormField<String>(
                        value: selectedCompany,
                        items:
                            [
                                  "-- Select Company --",
                                  "Nexar Pvt Ltd",
                                  "Aks Logistics",
                                  "Demo Company",
                                ]
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ),
                                )
                                .toList(),
                        onChanged: (val) =>
                            setState(() => selectedCompany = val),
                        decoration: const InputDecoration(
                          labelText: "Select Company *",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),

                    // MONTH
                    SizedBox(
                      width: 180,
                      child: DropdownButtonFormField<String>(
                        value: selectedMonth,
                        items:
                            [
                                  "January",
                                  "February",
                                  "March",
                                  "April",
                                  "May",
                                  "June",
                                  "July",
                                  "August",
                                  "September",
                                  "October",
                                  "November",
                                  "December",
                                ]
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ),
                                )
                                .toList(),
                        onChanged: (val) =>
                            setState(() => selectedMonth = val!),
                        decoration: const InputDecoration(
                          labelText: "Select Month *",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),

                    // YEAR
                    SizedBox(
                      width: 140,
                      child: DropdownButtonFormField<String>(
                        value: selectedYear,
                        items: ["2024", "2025", "2026"]
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (val) => setState(() => selectedYear = val!),
                        decoration: const InputDecoration(
                          labelText: "Select Year *",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),

                    // LOAD DATA BUTTON
                    ElevatedButton.icon(
                      onPressed: _loadEmployeeData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: tealColor,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                      ),
                      icon: const Icon(Icons.refresh, color: Colors.white),
                      label: const Text(
                        "Load Employee Data",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ----------------------------------------------------------
            // PAYROLL PREVIEW TABLE
            // ----------------------------------------------------------
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  // HEADER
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
                          "Employee Payroll Preview",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // TABLE
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columnSpacing: 20,
                      headingRowColor: WidgetStateProperty.all(
                        Colors.grey.shade100,
                      ),
                      columns: [
                        DataColumn(
                          label: Checkbox(
                            value: selectAll,
                            onChanged: _toggleSelectAll,
                          ),
                        ),
                        const DataColumn(label: Text("Employee")),
                        const DataColumn(label: Text("Base Salary")),
                        const DataColumn(label: Text("Transport")),
                        const DataColumn(label: Text("Housing")),
                        const DataColumn(label: Text("Meal")),
                        const DataColumn(label: Text("Other")),
                        const DataColumn(label: Text("Levy")),
                        const DataColumn(label: Text("OT Hours")),
                        const DataColumn(label: Text("OT Amount")),
                        const DataColumn(label: Text("Att. Days")),
                        const DataColumn(label: Text("Absent Days")),
                        const DataColumn(label: Text("LOP Days")),
                        const DataColumn(label: Text("Calendar")),
                        const DataColumn(label: Text("Other Ded.")),
                        const DataColumn(label: Text("Total Ded.")),
                      ],
                      rows: employeeData.isEmpty
                          ? []
                          : employeeData.map((emp) {
                              return DataRow(
                                selected: emp['selected'],
                                cells: [
                                  DataCell(
                                    Checkbox(
                                      value: emp['selected'],
                                      onChanged: (val) {
                                        _toggleEmployeeSelection(
                                          employeeData.indexOf(emp),
                                          val,
                                        );
                                      },
                                    ),
                                  ),
                                  DataCell(
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          emp['name'],
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          emp['id'],
                                          style: const TextStyle(
                                            color: Colors.black54,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  DataCell(Text(emp['base'].toString())),
                                  DataCell(Text(emp['transport'].toString())),
                                  DataCell(Text(emp['housing'].toString())),
                                  DataCell(Text(emp['meal'].toString())),
                                  DataCell(Text(emp['other'].toString())),
                                  DataCell(Text(emp['levy'].toString())),
                                  DataCell(Text(emp['otHours'].toString())),
                                  DataCell(Text(emp['otAmount'].toString())),
                                  DataCell(Text(emp['attDays'].toString())),
                                  DataCell(Text(emp['absentDays'].toString())),
                                  DataCell(Text(emp['lopDays'].toString())),
                                  DataCell(Text(emp['calendar'].toString())),
                                  DataCell(Text(emp['deductions'].toString())),
                                  DataCell(Text(emp['deductions'].toString())),
                                ],
                              );
                            }).toList(),
                    ),
                  ),

                  if (employeeData.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: Text(
                          'Select a month and click "Load Employee Data" to preview payroll',
                          style: TextStyle(color: Colors.black54),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ----------------------------------------------------------
            // SUMMARY ROW
            // ----------------------------------------------------------
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Selected Employees: ${employeeData.where((e) => e['selected']).length}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Total Net Payroll: \$${totalNetPayroll.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ----------------------------------------------------------
            // ACTION BUTTONS
            // ----------------------------------------------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                  label: const Text("Cancel"),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Payslips generated!")),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: tealColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                  ),
                  icon: const Icon(Icons.check_circle, color: Colors.white),
                  label: const Text(
                    "Generate Payslips",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
