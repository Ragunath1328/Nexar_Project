import 'package:flutter/material.dart';

import '../../../widgets/side_drawer_employee.dart';
import '../attendance/employee_mark_attendance_page.dart';
import '../attendance/employee_view_records_page.dart';
import '../attendance/employee_mark_ot_attendance_page.dart';
import '../leave/employee_request_leave_page.dart';

class EmployeeDashboardPage extends StatefulWidget {
  const EmployeeDashboardPage({super.key});

  @override
  State<EmployeeDashboardPage> createState() => _EmployeeDashboardPageState();
}

class _EmployeeDashboardPageState extends State<EmployeeDashboardPage> {
  int _currentIndex = 0;

  final List<String> _titles = const [
    "Employee Dashboard",
    "Attendance Log",
    "Leave",
    "Mark OT Attendance",
  ];

  late final List<Widget> _pages = const [
    EmployeeMarkAttendancePage(),
    EmployeeViewRecordsPage(),
    RequestLeavePage(),
    EmployeeMarkOTPage(), // ✅ NO Scaffold inside
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerEmployee(),

      appBar: AppBar(
        backgroundColor: const Color(0xFF00796B),
        title: Text(
          _titles[_currentIndex],
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: IndexedStack(index: _currentIndex, children: _pages),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF00796B),
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "Log"),
          BottomNavigationBarItem(icon: Icon(Icons.event_note), label: "Leave"),
          BottomNavigationBarItem(icon: Icon(Icons.timer), label: "Mark OT"),
        ],
      ),
    );
  }
}
