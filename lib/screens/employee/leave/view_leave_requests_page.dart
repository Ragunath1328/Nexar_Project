import 'package:flutter/material.dart';
import 'package:nexar/widgets/side_drawer_employee.dart';

class ViewLeaveRequestsPage extends StatelessWidget {
  const ViewLeaveRequestsPage({super.key});

  final Color teal = const Color(0xFF00796B);

  // -------------------------------
  // SAMPLE LEAVE DATA (Replace API)
  // -------------------------------
  final List<Map<String, dynamic>> leaveRequests = const [
    // Uncomment for testing list state
    // {
    //   "date": "28 Nov 2025",
    //   "type": "Annual Leave",
    //   "days": "2 Days",
    //   "status": "Approved",
    // },
    // {
    //   "date": "15 Nov 2025",
    //   "type": "Medical Leave",
    //   "days": "1 Day",
    //   "status": "Pending",
    // },
    // {
    //   "date": "02 Nov 2025",
    //   "type": "Comp-Off",
    //   "days": "1 Day",
    //   "status": "Rejected",
    // },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerEmployee(),

      appBar: AppBar(
        backgroundColor: teal,
        title: const Text(
          "My Leave Requests",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your recent leave applications",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: leaveRequests.isEmpty ? _emptyState() : _leaveTable(),
            ),
          ],
        ),
      ),
    );
  }

  // -----------------------------------------------------
  // EMPTY STATE UI
  // -----------------------------------------------------
  Widget _emptyState() {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inbox_outlined, size: 64, color: Colors.grey.shade500),
            const SizedBox(height: 14),
            const Text(
              "No Leave Requests Found",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "Your leave requests will appear here once submitted.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // -----------------------------------------------------
  // TABLE UI
  // -----------------------------------------------------
  Widget _leaveTable() {
    return Column(
      children: [
        _tableHeader(),
        const SizedBox(height: 8),

        Expanded(
          child: ListView.builder(
            itemCount: leaveRequests.length,
            itemBuilder: (context, index) {
              final item = leaveRequests[index];
              return _leaveRow(
                date: item["date"],
                type: item["type"],
                days: item["days"],
                status: item["status"],
              );
            },
          ),
        ),
      ],
    );
  }

  // -----------------------------------------------------
  // TABLE HEADER
  // -----------------------------------------------------
  Widget _tableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.teal.shade700,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: const [
          Expanded(flex: 2, child: Text("Date", style: _headerStyle)),
          Expanded(flex: 2, child: Text("Type", style: _headerStyle)),
          Expanded(child: Text("Days", style: _headerStyle)),
          Expanded(child: Text("Status", style: _headerStyle)),
          SizedBox(width: 40),
        ],
      ),
    );
  }

  static const TextStyle _headerStyle = TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
  );

  // -----------------------------------------------------
  // TABLE ROW
  // -----------------------------------------------------
  Widget _leaveRow({
    required String date,
    required String type,
    required String days,
    required String status,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          // ignore: deprecated_member_use
          BoxShadow(color: Colors.black12.withOpacity(0.05), blurRadius: 4),
        ],
      ),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(date)),
          Expanded(flex: 2, child: Text(type)),
          Expanded(child: Text(days)),
          Expanded(child: _statusBadge(status)),
          IconButton(
            icon: const Icon(Icons.remove_red_eye, color: Colors.teal),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  // -----------------------------------------------------
  // STATUS BADGE COLORS
  // -----------------------------------------------------
  Widget _statusBadge(String status) {
    Color bg;
    Color text;

    switch (status) {
      case "Approved":
        bg = Colors.green.shade100;
        text = Colors.green.shade800;
        break;
      case "Rejected":
        bg = Colors.red.shade100;
        text = Colors.red.shade800;
        break;
      default:
        bg = Colors.orange.shade100;
        text = Colors.orange.shade800;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: text,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}
