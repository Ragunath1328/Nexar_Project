import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class PayrollListPage extends StatefulWidget {
  const PayrollListPage({super.key});

  @override
  State<PayrollListPage> createState() => _PayrollListPageState();
}

class _PayrollListPageState extends State<PayrollListPage> {
  final Color tealColor = const Color(0xFF00796B);

  String selectedMonth = "All Months";
  String selectedYear = "All Years";

  // Empty payroll list — backend integration later
  final List<Map<String, dynamic>> payrollList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,

        // 🔥 Drawer icon white
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          "Payroll List",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Generate Payroll clicked")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: tealColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              icon: const Icon(Icons.add),
              label: const Text("Generate Payroll"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Export clicked")));
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white),
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.download),
              label: const Text("Export"),
            ),
          ),
        ],
      ),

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
                Text("Payroll", style: TextStyle(color: Colors.black54)),
              ],
            ),

            const SizedBox(height: 16),

            // Filter Card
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
                    decoration: BoxDecoration(
                      color: tealColor,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(10),
                      ),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: const [
                        Icon(Icons.filter_alt, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          "Filter",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Filter Body
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        // Month dropdown
                        SizedBox(
                          width: 180,
                          child: DropdownButtonFormField<String>(
                            initialValue: selectedMonth,
                            items:
                                [
                                      "All Months",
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
                              labelText: "Month",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),

                        // Year dropdown
                        SizedBox(
                          width: 180,
                          child: DropdownButtonFormField<String>(
                            initialValue: selectedYear,
                            items: ["All Years", "2024", "2025", "2026"]
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ),
                                )
                                .toList(),
                            onChanged: (val) =>
                                setState(() => selectedYear = val!),
                            decoration: const InputDecoration(
                              labelText: "Year",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),

                        // Filter Button
                        ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Filter functionality coming soon...",
                                ),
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
                            "Filter",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Payroll table or empty message
            payrollList.isEmpty
                ? _emptyMessage("No payroll records found")
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      child: DataTable(
                        headingRowColor: WidgetStateProperty.all(
                          Colors.grey.shade100,
                        ),
                        columns: const [
                          DataColumn(label: Text("Employee")),
                          DataColumn(label: Text("Pay Period")),
                          DataColumn(label: Text("Gross Pay")),
                          DataColumn(label: Text("CPF (Employee)")),
                          DataColumn(label: Text("CPF (Employer)")),
                          DataColumn(label: Text("Net Pay")),
                          DataColumn(label: Text("Status")),
                          DataColumn(label: Text("Actions")),
                        ],
                        rows: payrollList.map((data) {
                          return DataRow(
                            cells: [
                              DataCell(Text(data['employee'] ?? '')),
                              DataCell(Text(data['period'] ?? '')),
                              DataCell(
                                Text(data['grossPay']?.toString() ?? ''),
                              ),
                              DataCell(
                                Text(data['cpfEmployee']?.toString() ?? ''),
                              ),
                              DataCell(
                                Text(data['cpfEmployer']?.toString() ?? ''),
                              ),
                              DataCell(Text(data['netPay']?.toString() ?? '')),
                              DataCell(Text(data['status'] ?? '')),
                              const DataCell(Icon(Icons.more_vert)),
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

  // Empty message widget
  Widget _emptyMessage(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          const Icon(Icons.folder_open, color: Colors.grey, size: 48),
          const SizedBox(height: 10),
          Text(
            message,
            style: const TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
