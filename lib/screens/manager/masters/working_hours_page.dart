import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class WorkingHoursPage extends StatefulWidget {
  const WorkingHoursPage({super.key});

  @override
  State<WorkingHoursPage> createState() => _WorkingHoursPageState();
}

class _WorkingHoursPageState extends State<WorkingHoursPage> {
  final Color tealColor = const Color(0xFF00796B);
  final TextEditingController _searchController = TextEditingController();

  // Placeholder list — later from backend API
  List<Map<String, dynamic>> workingHoursList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,

        // 🔥 Drawer hamburger icon → WHITE
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          "Working Hours",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Add Working Hour - Coming soon..."),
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
              icon: const Icon(Icons.add_circle_outline),
              label: const Text("Add Working Hour"),
            ),
          ),
        ],
      ),

      // ========================== BODY ==========================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -------- Breadcrumb --------
            Row(
              children: const [
                Icon(Icons.access_time_filled, color: Colors.teal, size: 18),
                SizedBox(width: 6),
                Text("Masters", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 16),
                Text("Working Hours", style: TextStyle(color: Colors.black54)),
              ],
            ),

            const SizedBox(height: 16),

            // ---------------- FILTER CARD ----------------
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

                  // Filter Body
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        SizedBox(
                          width: 250,
                          child: TextField(
                            controller: _searchController,
                            decoration: const InputDecoration(
                              labelText: "Search working hours...",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Search coming soon..."),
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

            // ---------------- TABLE / EMPTY VIEW ----------------
            workingHoursList.isEmpty ? _emptyState() : _workingHoursTable(),
          ],
        ),
      ),
    );
  }

  // ======================== EMPTY TABLE ========================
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
          Icon(Icons.access_time, color: Colors.grey, size: 48),
          SizedBox(height: 10),
          Text("No working hours found", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // ======================== WORKING HOURS TABLE ========================
  Widget _workingHoursTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(Colors.grey.shade100),
        border: TableBorder.all(color: Colors.grey.shade300, width: 0.5),
        columns: const [
          DataColumn(label: Text("Working Hour Name")),
          DataColumn(label: Text("Start Time")),
          DataColumn(label: Text("End Time")),
          DataColumn(label: Text("Break Duration")),
          DataColumn(label: Text("Actions")),
        ],
        rows: workingHoursList.map((data) {
          return DataRow(
            cells: [
              DataCell(Text(data['name'] ?? '')),
              DataCell(Text(data['start'] ?? '')),
              DataCell(Text(data['end'] ?? '')),
              DataCell(Text(data['break'] ?? '')),
              DataCell(
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_forever, color: Colors.red),
                      onPressed: () {},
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
