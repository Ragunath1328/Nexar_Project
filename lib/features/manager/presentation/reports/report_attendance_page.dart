// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../widgets/side_drawer_manager.dart';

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
        iconTheme: const IconThemeData(color: Colors.white, size: 24),

        title: const Text(
          "Attendance Report",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.arrow_back, size: 18),
              label: const Text("Back", style: TextStyle(fontSize: 12)),
            ),
          ),

          // Export CSV
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Attendance report exported as CSV",
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: tealColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.file_download, size: 18),
              label: const Text("Export CSV", style: TextStyle(fontSize: 12)),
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
              children: [
                const Icon(Icons.dashboard, color: Colors.teal, size: 18),
                const SizedBox(width: 6),
                const Text(
                  "Dashboard",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right, size: 16),
                const Text(
                  "Reports",
                  style: TextStyle(color: Colors.black54, fontSize: 13),
                ),
                const Icon(Icons.chevron_right, size: 16),
                const Text(
                  "Attendance",
                  style: TextStyle(color: Colors.black54, fontSize: 13),
                ),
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
              style: TextStyle(color: Colors.black54, fontSize: 14),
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
                            content: Text(
                              "Filter applied (demo only)",
                              style: TextStyle(fontSize: 13),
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
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(
                        Icons.filter_list,
                        color: Colors.white,
                        size: 20,
                      ),
                      label: const Text(
                        "Filter",
                        style: TextStyle(color: Colors.white, fontSize: 14),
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
                        child: const Column(
                          children: [
                            Icon(
                              Icons.folder_open,
                              color: Colors.grey,
                              size: 48,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "No records found for selected date range",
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
                        dataRowHeight: 52,
                        columnSpacing: 20,
                        horizontalMargin: 16,
                        columns: [
                          DataColumn(
                            label: const Text(
                              "Date",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: const Text(
                              "Employee ID",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: const Text(
                              "Employee Name",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: const Text(
                              "Department",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: const Text(
                              "Clock In",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: const Text(
                              "Clock Out",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: const Text(
                              "Work Hours",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: const Text(
                              "Overtime",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          DataColumn(
                            label: const Text(
                              "Status",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                        rows: attendanceRecords.map((record) {
                          return DataRow(
                            cells: [
                              DataCell(
                                Text(
                                  record['date'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  record['id'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  record['name'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  record['department'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  record['clockIn'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  record['clockOut'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  record['workHours'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  record['overtime'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                              DataCell(
                                Text(
                                  record['status'] ?? '',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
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
        style: const TextStyle(fontSize: 14),
        controller: TextEditingController(text: _formatDate(date)),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 14),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          suffixIcon: IconButton(
            icon: const Icon(Icons.calendar_today, size: 20),
            onPressed: () => _selectDate(context, isStart),
          ),
        ),
      ),
    );
  }

  Widget _quickButton(String label) {
    return OutlinedButton.icon(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "$label selected",
              style: const TextStyle(fontSize: 13),
            ),
          ),
        );
      },
      icon: const Icon(Icons.calendar_month, size: 18),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
