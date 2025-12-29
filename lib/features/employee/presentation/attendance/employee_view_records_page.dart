// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../logic/attendance_provider.dart';
import '../../logic/employee_profile_provider.dart';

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

    try {
      final data = await attendance.fetchAttendanceRecords(
        empId,
        token: emp.token,
      );

      setState(() {
        records = data;
        loading = false;
      });
    } catch (e) {
      debugPrint("Records load failed: $e");
      setState(() {
        records = [];
        loading = false;
      });
    }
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
                child: Consumer<AttendanceProvider>(
                  builder: (context, attendance, _) {
                    if (attendance.loading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (attendance.errorMessage != null) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: Colors.red,
                                size: 48,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                attendance.errorMessage!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.red),
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: loadRecords,
                                child: const Text("Retry"),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    if (records.isEmpty) {
                      return const Center(
                        child: Text("No attendance records found"),
                      );
                    }
                    return ListView.builder(
                      itemCount: records.length,
                      itemBuilder: (_, index) {
                        return _recordRow(records[index]);
                      },
                    );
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
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Filter",
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: TextField(
                  style: const TextStyle(fontSize: 13),
                  decoration: InputDecoration(
                    labelText: 'Date Range',
                    labelStyle: const TextStyle(fontSize: 13),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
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
                  style: const TextStyle(fontSize: 13),
                  decoration: InputDecoration(
                    labelText: 'Employee',
                    labelStyle: const TextStyle(fontSize: 13),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              ElevatedButton.icon(
                onPressed: loadRecords,
                icon: const Icon(Icons.search, size: 18),
                label: const Text("Filter", style: TextStyle(fontSize: 13)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: tealColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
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
        children: [
          Expanded(flex: 2, child: Text("Date", style: _headerStyle())),
          Expanded(child: Text("Status", style: _headerStyle())),
          Expanded(child: Text("Clock In", style: _headerStyle())),
          Expanded(child: Text("Clock Out", style: _headerStyle())),
          Expanded(child: Text("Total Hrs", style: _headerStyle())),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  TextStyle _headerStyle() => const TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 12,
  );

  // --------------------------------------------------
  // RECORD ROW
  Widget _recordRow(dynamic rec) {
    final String date = rec["date"] ?? "";
    final String inTime = rec["check_in"] ?? rec["clock_in"] ?? "";
    final String outTime = rec["check_out"] ?? rec["clock_out"] ?? "";

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              date.isEmpty ? "-" : date,
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Expanded(
            child: Text(
              rec["status"] ?? "-",
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Expanded(
            child: Text(
              _toLocalTime(inTime, date),
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Expanded(
            child: Text(
              _toLocalTime(outTime, date),
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Expanded(
            child: Text(
              rec["total_hours"]?.toString() ?? "-",
              style: const TextStyle(fontSize: 12),
            ),
          ),
          const Icon(Icons.remove_red_eye, color: Colors.teal, size: 20),
        ],
      ),
    );
  }

  String _toLocalTime(String timeStr, String dateStr) {
    if (timeStr.isEmpty || timeStr == "-" || dateStr.isEmpty) return "-";
    try {
      // Backend: "19:38:36.897249", Date: "2025-12-27"
      // Combine to "2025-12-27T19:38:36.897249Z"
      final fullUtc = "${dateStr}T${timeStr}Z";
      final dt = DateTime.parse(fullUtc).toLocal();
      return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    } catch (_) {
      return timeStr;
    }
  }
}
