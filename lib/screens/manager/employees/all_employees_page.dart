// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';
import 'add_employee_page.dart';

class AllEmployeesPage extends StatefulWidget {
  const AllEmployeesPage({super.key});

  @override
  State<AllEmployeesPage> createState() => _AllEmployeesPageState();
}

class _AllEmployeesPageState extends State<AllEmployeesPage> {
  final Color tealColor = const Color(0xFF00796B);
  final TextEditingController _searchController = TextEditingController();

  /// 🔥 Dummy employee list (UI only)
  List<Map<String, dynamic>> employees = [
    {
      "employee_id": "EMP001",
      "first_name": "John",
      "last_name": "Samuel",
      "email": "john.s@example.com",
      "designation": "Driver",
      "department": "Logistics"
    },
    {
      "employee_id": "EMP002",
      "first_name": "Priya",
      "last_name": "Kumar",
      "email": "priya.k@example.com",
      "designation": "Manager",
      "department": "Operations"
    },
    {
      "employee_id": "EMP003",
      "first_name": "David",
      "last_name": "Lee",
      "email": "david.l@example.com",
      "designation": "Supervisor",
      "department": "Warehouse"
    },
  ];

  List<Map<String, dynamic>> filtered = [];

  @override
  void initState() {
    super.initState();
    filtered = List.from(employees); // Initial copy

    _searchController.addListener(_onSearch);
  }

  void _onSearch() {
    final query = _searchController.text.toLowerCase();

    setState(() {
      filtered = employees.where((emp) {
        return emp["first_name"].toLowerCase().contains(query) ||
            emp["last_name"].toLowerCase().contains(query) ||
            emp["email"].toLowerCase().contains(query) ||
            emp["designation"].toLowerCase().contains(query) ||
            emp["department"].toLowerCase().contains(query) ||
            emp["employee_id"].toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Employees",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddEmployeePage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: tealColor,
              ),
              icon: const Icon(Icons.add),
              label: const Text("Add Employee"),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // SEARCH BOX
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: "Search employees...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // EMPTY UI
            if (filtered.isEmpty) _emptyState(),

            // TABLE
            if (filtered.isNotEmpty)
              Expanded(child: _employeeTable(filtered)),
          ],
        ),
      ),
    );
  }

  // EMPTY UI
  Widget _emptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      alignment: Alignment.center,
      child: const Column(
        children: [
          Icon(Icons.folder_open, size: 60, color: Colors.grey),
          SizedBox(height: 10),
          Text("No employees found", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // TABLE UI
  Widget _employeeTable(List<Map<String, dynamic>> list) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStatePropertyAll(Colors.grey.shade200),
        columns: const [
          DataColumn(label: Text("ID")),
          DataColumn(label: Text("Name")),
          DataColumn(label: Text("Email")),
          DataColumn(label: Text("Designation")),
          DataColumn(label: Text("Department")),
          DataColumn(label: Text("Actions")),
        ],
        rows: list.map((emp) {
          return DataRow(
            cells: [
              DataCell(Text(emp["employee_id"])),
              DataCell(Text("${emp["first_name"]} ${emp["last_name"]}")),
              DataCell(Text(emp["email"])),
              DataCell(Text(emp["designation"])),
              DataCell(Text(emp["department"])),

              // ACTION COLUMN
              DataCell(
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.visibility, color: Colors.teal),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon:
                          const Icon(Icons.edit, color: Colors.orangeAccent),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () {
                        setState(() {
                          employees.remove(emp);
                          filtered.remove(emp);
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Employee removed (UI only)"),
                            backgroundColor: Colors.redAccent,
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
    );
  }
}
