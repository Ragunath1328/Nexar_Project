import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class DepartmentsPage extends StatefulWidget {
  const DepartmentsPage({super.key});

  @override
  State<DepartmentsPage> createState() => _DepartmentsPageState();
}

class _DepartmentsPageState extends State<DepartmentsPage> {
  final Color tealColor = const Color(0xFF00796B);
  final TextEditingController _searchController = TextEditingController();

  // Placeholder list for now
  List<Map<String, dynamic>> departmentList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,

        // 🔥 Drawer icon (3 bar) changed to white
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          "Departments",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Add Department - Coming soon..."),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: tealColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              icon: const Icon(Icons.add),
              label: const Text("Add Department"),
            ),
          ),
        ],
      ),

      // ==================== BODY ====================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumb
            Row(
              children: const [
                Icon(Icons.settings, color: Colors.teal, size: 18),
                SizedBox(width: 6),
                Text("Masters", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 16),
                Text("Departments", style: TextStyle(color: Colors.black54)),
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
                children: [
                  // Header
                  Container(
                    width: double.infinity,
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

                  // Body
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        // Search box
                        SizedBox(
                          width: 250,
                          child: TextField(
                            controller: _searchController,
                            decoration: const InputDecoration(
                              labelText: "Search department...",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),

                        ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Search functionality coming soon...",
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
                            "Search",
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

            // Table or Empty state
            departmentList.isEmpty ? _emptyTable() : _departmentTable(),
          ],
        ),
      ),
    );
  }

  // ==================== EMPTY VIEW ====================
  Widget _emptyTable() {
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
          Icon(Icons.folder_off, color: Colors.grey, size: 48),
          SizedBox(height: 10),
          Text("No departments found", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // ==================== DEPARTMENT TABLE ====================
  Widget _departmentTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        border: TableBorder.all(color: Colors.grey.shade300, width: 0.5),
        headingRowColor: WidgetStateProperty.all(Colors.grey.shade100),
        columns: const [
          DataColumn(label: Text("Department Name")),
          DataColumn(label: Text("Description")),
          DataColumn(label: Text("Actions")),
        ],
        rows: departmentList.map((data) {
          return DataRow(
            cells: [
              DataCell(Text(data['name'] ?? '')),
              DataCell(Text(data['description'] ?? '')),
              DataCell(
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red), onPressed: () {  },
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
