// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/attendance_provider.dart';
import '../../../providers/employee_profile_provider.dart';

class EmployeeViewRecordsPage extends StatefulWidget {
  const EmployeeViewRecordsPage({super.key});

  @override
  State<EmployeeViewRecordsPage> createState() =>
      _EmployeeViewRecordsPageState();
}

class _EmployeeViewRecordsPageState extends State<EmployeeViewRecordsPage> {
  final Color tealColor = const Color(0xFF00796B);

  List<dynamic> records = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    Future.microtask(loadRecords);
  }

  Future<void> loadRecords() async {
    final attendance = context.read<AttendanceProvider>();
    final emp = context.read<EmployeeProfileProvider>();

    final int empId = emp.employeeId ?? 0;

    if (empId == 0) {
      setState(() => loading = false);
      return;
    }

    final data = await attendance.fetchAttendanceRecords(empId);

    setState(() {
      records = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ❌ NO DRAWER
      // ❌ NO APPBAR
      backgroundColor: Colors.grey.shade100,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _filterBox(),
              const SizedBox(height: 20),
              _tableHeader(),
              const SizedBox(height: 6),

              Expanded(
                child: loading
                    ? const Center(child: CircularProgressIndicator())
                    : records.isEmpty
                    ? const Center(child: Text("No attendance records found"))
                    : ListView.builder(
                        itemCount: records.length,
                        itemBuilder: (_, index) {
                          return _recordRow(records[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------
  // FILTER BOX
  Widget _filterBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(color: Color.fromARGB(15, 0, 0, 0), blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Filter",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    labelText: 'Date Range',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: TextField(
                  enabled: false,
                  decoration: InputDecoration(
                    labelText: 'Employee',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              ElevatedButton.icon(
                onPressed: loadRecords,
                icon: const Icon(Icons.search),
                label: const Text("Filter"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: tealColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 22,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // TABLE HEADER
  Widget _tableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.teal.shade700,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: const [
          Expanded(flex: 2, child: Text("Date", style: _headerStyle)),
          Expanded(child: Text("Status", style: _headerStyle)),
          Expanded(child: Text("Clock In", style: _headerStyle)),
          Expanded(child: Text("Clock Out", style: _headerStyle)),
          Expanded(child: Text("Total Hrs", style: _headerStyle)),
          SizedBox(width: 40),
        ],
      ),
    );
  }

  static const TextStyle _headerStyle = TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
  );

  // --------------------------------------------------
  // RECORD ROW
  Widget _recordRow(dynamic rec) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        boxShadow: const [
          BoxShadow(color: Color.fromARGB(10, 0, 0, 0), blurRadius: 4),
        ],
      ),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(rec["date"] ?? "-")),
          Expanded(child: Text(rec["status"] ?? "-")),
          Expanded(child: Text(rec["check_in"] ?? rec["clock_in"] ?? "-")),
          Expanded(child: Text(rec["check_out"] ?? rec["clock_out"] ?? "-")),
          Expanded(child: Text(rec["total_hours"]?.toString() ?? "-")),
          const Icon(Icons.remove_red_eye, color: Colors.teal),
        ],
      ),
    );
  }
}
