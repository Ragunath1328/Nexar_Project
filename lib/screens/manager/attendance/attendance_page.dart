// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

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
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Attendance Records",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- BREADCRUMB ----------------
            Row(
              children: const [
                Icon(Icons.calendar_today, color: Colors.teal, size: 18),
                SizedBox(width: 6),
                Text(
                  "Attendance",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 16),
                Text("Records", style: TextStyle(color: Colors.black54)),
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
                    decoration: const InputDecoration(
                      labelText: "Date Range",
                      border: OutlineInputBorder(),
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
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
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
                    decoration: const InputDecoration(
                      labelText: "Employee",
                      hintText: "Search employee...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                ElevatedButton.icon(
                  onPressed: () {
                    // Only UI
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Filter (UI Only)")),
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
        children: const [
          Icon(Icons.folder_open, color: Colors.grey, size: 48),
          SizedBox(height: 10),
          Text(
            "No attendance records found",
            style: TextStyle(color: Colors.grey),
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
        headingRowColor: MaterialStateProperty.all(Colors.grey.shade200),
        border: TableBorder.all(color: Colors.grey.shade300),
        columns: const [
          DataColumn(label: Text("Employee")),
          DataColumn(label: Text("Date")),
          DataColumn(label: Text("Status")),
          DataColumn(label: Text("Clock In")),
          DataColumn(label: Text("Clock Out")),
          DataColumn(label: Text("Hours")),
          DataColumn(label: Text("Overtime")),
          DataColumn(label: Text("Actions")),
        ],
        rows: attendanceData.map((data) {
          return DataRow(
            cells: [
              DataCell(Text(data['employee'])),
              DataCell(Text(data['date'])),
              DataCell(Text(data['status'])),
              DataCell(Text(data['clockIn'])),
              DataCell(Text(data['clockOut'])),
              DataCell(Text(data['hours'])),
              DataCell(Text(data['overtime'])),
              DataCell(
                IconButton(
                  icon: const Icon(Icons.visibility, color: Colors.teal),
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
