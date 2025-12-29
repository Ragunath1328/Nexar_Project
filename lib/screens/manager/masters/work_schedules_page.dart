import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class WorkSchedulesPage extends StatefulWidget {
  const WorkSchedulesPage({super.key});

  @override
  State<WorkSchedulesPage> createState() => _WorkSchedulesPageState();
}

class _WorkSchedulesPageState extends State<WorkSchedulesPage> {
  final Color tealColor = const Color(0xFF00796B);

  final TextEditingController _searchController = TextEditingController();

  // Placeholder list (later from API)
  List<Map<String, dynamic>> scheduleList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,

        // 🔥 Drawer menu icon (3 lines) changed to WHITE
        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(
          "Work Schedules",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Add Work Schedule - Coming soon..."),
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
              label: const Text("Add Schedule"),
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
                Icon(Icons.schedule, color: Colors.teal, size: 18),
                SizedBox(width: 6),
                Text("Masters", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 16),
                Text("Work Schedules", style: TextStyle(color: Colors.black54)),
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
                  // Filter Header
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

                  // Filter body
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        SizedBox(
                          width: 250,
                          child: TextField(
                            controller: _searchController,
                            decoration: const InputDecoration(
                              labelText: "Search schedule...",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Filter coming soon..."),
                              ),
                            );
                          },
                          icon: const Icon(Icons.search, color: Colors.white),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: tealColor,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                          ),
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
            scheduleList.isEmpty ? _emptyState() : _scheduleTable(),
          ],
        ),
      ),
    );
  }

  // ======================== EMPTY VIEW ========================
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
          const Icon(Icons.schedule_outlined, size: 48, color: Colors.grey),
          const SizedBox(height: 10),
          const Text(
            "No work schedules found",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // ======================== TABLE VIEW ========================
  Widget _scheduleTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(Colors.grey.shade100),
        border: TableBorder.all(color: Colors.grey.shade300, width: 0.5),
        columns: const [
          DataColumn(label: Text("Schedule Name")),
          DataColumn(label: Text("Shift Type")),
          DataColumn(label: Text("Start Time")),
          DataColumn(label: Text("End Time")),
          DataColumn(label: Text("Actions")),
        ],
        rows: scheduleList.map((data) {
          return DataRow(
            cells: [
              DataCell(Text(data['name'] ?? '')),
              DataCell(Text(data['shift'] ?? '')),
              DataCell(Text(data['start'] ?? '')),
              DataCell(Text(data['end'] ?? '')),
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
