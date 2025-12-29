// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class ReportAttendancePage extends StatefulWidget {
  const ReportAttendancePage({super.key});

  @override
  State<ReportAttendancePage> createState() => _ReportAttendancePageState();
}

class _ReportAttendancePageState extends State<ReportAttendancePage> {
  final Color tealColor = const Color(0xFF00796B);

  DateTime? startDate = DateTime(2025, 11, 1);
  DateTime? endDate = DateTime(2025, 11, 11);

  // Empty — will be filled when backend integrated
  final List<Map<String, dynamic>> attendanceRecords = [];

  Future<void> _selectDate(BuildContext context, bool isStart) async {
    DateTime initialDate = isStart
        ? (startDate ?? DateTime.now())
        : (endDate ?? DateTime.now());

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return "${date.day.toString().padLeft(2, '0')}-"
        "${date.month.toString().padLeft(2, '0')}-"
        "${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,

        // 🔥 Make 3-bar/hamburger drawer icon WHITE
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          "Attendance Report",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          // Back button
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

          // Export CSV
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Attendance report exported as CSV"),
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

      // ---------------- BODY ----------------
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
                Text("Attendance", style: TextStyle(color: Colors.black54)),
              ],
            ),
            const SizedBox(height: 16),

            // Header
            Row(
              children: [
                Icon(Icons.calendar_today, color: tealColor, size: 28),
                const SizedBox(width: 8),
                Text(
                  "Attendance Report",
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
              "Date-wise attendance records with clock-in/out and overtime",
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),

            // ---------------- FILTER CARD ----------------
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _buildDatePickerField("Start Date", startDate, true),
                    _buildDatePickerField("End Date", endDate, false),

                    // Apply filter
                    ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Filter applied (demo only)"),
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
                      icon: const Icon(Icons.filter_list, color: Colors.white),
                      label: const Text(
                        "Filter",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                    // Quick filter buttons
                    _quickButton("Today"),
                    _quickButton("This Week"),
                    _quickButton("This Month"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ---------------- TABLE ----------------
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: attendanceRecords.isEmpty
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
                              "No attendance records found for selected date range",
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
                          DataColumn(label: Text("Date")),
                          DataColumn(label: Text("Employee ID")),
                          DataColumn(label: Text("Employee Name")),
                          DataColumn(label: Text("Department")),
                          DataColumn(label: Text("Clock In")),
                          DataColumn(label: Text("Clock Out")),
                          DataColumn(label: Text("Work Hours")),
                          DataColumn(label: Text("Overtime")),
                          DataColumn(label: Text("Status")),
                        ],
                        rows: attendanceRecords.map((record) {
                          return DataRow(
                            cells: [
                              DataCell(Text(record['date'] ?? '')),
                              DataCell(Text(record['id'] ?? '')),
                              DataCell(Text(record['name'] ?? '')),
                              DataCell(Text(record['department'] ?? '')),
                              DataCell(Text(record['clockIn'] ?? '')),
                              DataCell(Text(record['clockOut'] ?? '')),
                              DataCell(Text(record['workHours'] ?? '')),
                              DataCell(Text(record['overtime'] ?? '')),
                              DataCell(Text(record['status'] ?? '')),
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

  // ---------------- WIDGET HELPERS ----------------

  Widget _buildDatePickerField(String label, DateTime? date, bool isStart) {
    return SizedBox(
      width: 200,
      child: TextField(
        readOnly: true,
        controller: TextEditingController(text: _formatDate(date)),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIcon: IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => _selectDate(context, isStart),
          ),
        ),
      ),
    );
  }

  Widget _quickButton(String label) {
    return OutlinedButton.icon(
      onPressed: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("$label selected")));
      },
      icon: const Icon(Icons.calendar_month),
      label: Text(label),
    );
  }
}
