// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import '../widgets/side_drawer_manager.dart';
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
      "department": "Logistics",
    },
    {
      "employee_id": "EMP002",
      "first_name": "Priya",
      "last_name": "Kumar",
      "email": "priya.k@example.com",
      "designation": "Manager",
      "department": "Operations",
    },
    {
      "employee_id": "EMP003",
      "first_name": "David",
      "last_name": "Lee",
      "email": "david.l@example.com",
      "designation": "Supervisor",
      "department": "Warehouse",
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
        iconTheme: const IconThemeData(color: Colors.white, size: 24),
        title: const Text(
          "Employees",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.add, size: 18),
              label: const Text(
                "Add Employee",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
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
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                labelText: "Search employees...",
                labelStyle: const TextStyle(fontSize: 14),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // EMPTY UI
            if (filtered.isEmpty) _emptyState(),

            // TABLE
            if (filtered.isNotEmpty) Expanded(child: _employeeTable(filtered)),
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
      child: Column(
        children: [
          const Icon(Icons.folder_open, size: 60, color: Colors.grey),
          const SizedBox(height: 10),
          const Text(
            "No employees found",
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ],
      ),
    );
  }

  // TABLE UI
  Widget _employeeTable(List<Map<String, dynamic>> list) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStatePropertyAll(Colors.grey.shade200),
        dataRowHeight: 52,
        horizontalMargin: 16,
        columnSpacing: 20,
        columns: [
          DataColumn(
            label: Text(
              "ID",
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Name",
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Email",
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Designation",
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Department",
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              "Actions",
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
        ],
        rows: list.map((emp) {
          return DataRow(
            cells: [
              DataCell(
                Text(emp["employee_id"], style: const TextStyle(fontSize: 13)),
              ),
              DataCell(
                Text(
                  "${emp["first_name"]} ${emp["last_name"]}",
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              DataCell(
                Text(emp["email"], style: const TextStyle(fontSize: 13)),
              ),
              DataCell(
                Text(emp["designation"], style: const TextStyle(fontSize: 13)),
              ),
              DataCell(
                Text(emp["department"], style: const TextStyle(fontSize: 13)),
              ),

              // ACTION COLUMN
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.visibility,
                        color: Colors.teal,
                        size: 20,
                      ),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.edit,
                        color: Colors.orangeAccent,
                        size: 20,
                      ),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.redAccent,
                        size: 20,
                      ),
                      onPressed: () {
                        setState(() {
                          employees.remove(emp);
                          filtered.remove(emp);
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text(
                              "Employee removed (UI only)",
                              style: TextStyle(fontSize: 13),
                            ),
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
