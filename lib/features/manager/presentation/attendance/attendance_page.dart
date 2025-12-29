// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../widgets/side_drawer_manager.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  final Color tealColor = const Color(0xFF00796B);

  final TextEditingController _employeeController = TextEditingController();
  String selectedRange = "Today";

  /// ✔ Dummy sample attendance data (UI Only)
  final List<Map<String, dynamic>> attendanceData = [
    {
      "employee": "John Doe",
      "date": "28-Jan-2025",
      "status": "Present",
      "clockIn": "09:02 AM",
      "clockOut": "06:15 PM",
      "hours": "9.2",
      "overtime": "01:15",
    },
    {
      "employee": "Sarah Lee",
      "date": "28-Jan-2025",
      "status": "Late",
      "clockIn": "09:45 AM",
      "clockOut": "06:05 PM",
      "hours": "8.3",
      "overtime": "-",
    },
    {
      "employee": "David Tan",
      "date": "28-Jan-2025",
      "status": "Absent",
      "clockIn": "-",
      "clockOut": "-",
      "hours": "-",
      "overtime": "-",
    },
  ];

  @override
  void dispose() {
    _employeeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,
        iconTheme: const IconThemeData(color: Colors.white, size: 24),
        title: const Text(
          "Attendance Records",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- BREADCRUMB ----------------
            Row(
              children: [
                const Icon(Icons.calendar_today, color: Colors.teal, size: 28),
                const SizedBox(width: 6),
                const Text(
                  "Attendance",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right, size: 16),
                const Text(
                  "Records",
                  style: TextStyle(color: Colors.black54, fontSize: 18),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ---------------- FILTER BOX ----------------
            _buildFilterCard(),

            const SizedBox(height: 20),

            // ---------------- TABLE / EMPTY ----------------
            attendanceData.isEmpty ? _emptyState() : _attendanceTable(),
          ],
        ),
      ),
    );
  }

  // FILTER UI
  Widget _buildFilterCard() {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title bar
          Container(
            decoration: BoxDecoration(
              color: tealColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Icon(Icons.filter_alt, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                const Text(
                  "Filter",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),

          // Filter inputs
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                SizedBox(
                  width: 180,
                  child: DropdownButtonFormField<String>(
                    value: selectedRange,
                    style: const TextStyle(fontSize: 18, color: Colors.black87),
                    decoration: InputDecoration(
                      labelText: "Date Range",
                      labelStyle: const TextStyle(fontSize: 14),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    items:
                        [
                              "Today",
                              "Yesterday",
                              "This Week",
                              "Last Week",
                              "This Month",
                              "Last Month",
                            ]
                            .map(
                              (e) => DropdownMenuItem(
                                value: e,
                                child: Text(
                                  e,
                                  style: const TextStyle(fontSize: 18),
                                ),
                              ),
                            )
                            .toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => selectedRange = val);
                    },
                  ),
                ),

                SizedBox(
                  width: 250,
                  child: TextField(
                    controller: _employeeController,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      labelText: "Employee",
                      labelStyle: const TextStyle(fontSize: 14),
                      hintText: "Search employee...",
                      hintStyle: const TextStyle(fontSize: 18),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),

                ElevatedButton.icon(
                  onPressed: () {
                    // Only UI
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Filter (UI Only)",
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
                  icon: const Icon(Icons.search, color: Colors.white, size: 20),
                  label: const Text(
                    "Filter",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // EMPTY STATE
  Widget _emptyState() {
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
          const Text(
            "No attendance records found",
            style: TextStyle(color: Colors.grey, fontSize: 18),
          ),
        ],
      ),
    );
  }

  // ATTENDANCE TABLE
  Widget _attendanceTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(Colors.grey.shade200),
        dataRowHeight: 72,
        columnSpacing: 20,
        horizontalMargin: 16,
        border: TableBorder.all(color: Colors.grey.shade300),
        columns: const [
          DataColumn(
            label: Text(
              "Employee",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Date",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Status",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Clock In",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Clock Out",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Hours",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Overtime",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Actions",
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
        ],
        rows: attendanceData.map((data) {
          return DataRow(
            cells: [
              DataCell(
                Text(data['employee'], style: const TextStyle(fontSize: 17)),
              ),
              DataCell(
                Text(data['date'], style: const TextStyle(fontSize: 17)),
              ),
              DataCell(
                Text(data['status'], style: const TextStyle(fontSize: 17)),
              ),
              DataCell(
                Text(data['clockIn'], style: const TextStyle(fontSize: 17)),
              ),
              DataCell(
                Text(data['clockOut'], style: const TextStyle(fontSize: 17)),
              ),
              DataCell(
                Text(data['hours'], style: const TextStyle(fontSize: 17)),
              ),
              DataCell(
                Text(data['overtime'], style: const TextStyle(fontSize: 17)),
              ),
              DataCell(
                IconButton(
                  icon: const Icon(
                    Icons.visibility,
                    color: Colors.teal,
                    size: 20,
                  ),
                  onPressed: () {},
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
