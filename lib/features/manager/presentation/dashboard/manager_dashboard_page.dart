// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../widgets/side_drawer_manager.dart';

class ManagerDashboardPage extends StatefulWidget {
  const ManagerDashboardPage({super.key});

  @override
  State<ManagerDashboardPage> createState() => _ManagerDashboardPageState();
}

class _ManagerDashboardPageState extends State<ManagerDashboardPage> {
  // 🔥 Static sample data — UI Only (NO API)
  final double attendanceRate = 92.5;
  final int totalEmployees = 48;
  final int presentToday = 41;
  final int pendingLeave = 6;

  @override
  Widget build(BuildContext context) {
    const Color teal = Color(0xFF00796B);

    return Scaffold(
      drawer: const SideDrawerManager(),
      appBar: AppBar(
        backgroundColor: teal,
        iconTheme: const IconThemeData(color: Colors.white, size: 24),
        title: const Text(
          "Dashboard",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.4,
            fontSize: 18,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _actionButtons(),
            const SizedBox(height: 24),
            _welcomeSection(),
            const SizedBox(height: 24),
            _topCards(),
            const SizedBox(height: 24),
            _smallCards(),
            const SizedBox(height: 30),
            _chartsRow(),
            const SizedBox(height: 24),
            _recentAndActions(),
            const SizedBox(height: 24),
            _upcomingEvents(),
          ],
        ),
      ),
    );
  }

  // -----------------------------------------------------------
  // ACTION BUTTONS
  // -----------------------------------------------------------
  Widget _actionButtons() {
    const teal = Color(0xFF00796B);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.access_time, color: Colors.white, size: 18),
          label: const Text(
            "Mark Attendance",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: teal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        const SizedBox(width: 12),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.flight_takeoff, color: teal, size: 18),
          label: const Text(
            "Request Leave",
            style: TextStyle(
              color: teal,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: teal, width: 1.5),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ],
    );
  }

  // -----------------------------------------------------------
  // WELCOME SECTION
  // -----------------------------------------------------------
  Widget _welcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Welcome back, Manager!",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          "Here’s your work summary for today:",
          style: TextStyle(color: Colors.black54, fontSize: 14),
        ),
      ],
    );
  }

  // -----------------------------------------------------------
  // TOP METRIC CARDS (Static values)
  // -----------------------------------------------------------
  Widget _topCards() {
    const teal = Color(0xFF00796B);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _metricCard(
            icon: Icons.calendar_month,
            title: "Attendance Rate",
            value: "$attendanceRate%",
            badge: "LIVE",
            subtitle: "Based on today's attendance",
            color: teal,
          ),
          _metricCard(
            icon: Icons.people,
            title: "Total Employees",
            value: totalEmployees.toString(),
            badge: "LIVE",
            subtitle: "In your company",
            color: teal,
          ),
          _metricCard(
            icon: Icons.check_circle,
            title: "Present Today",
            value: presentToday.toString(),
            badge: "TODAY",
            subtitle: "Checked-in employees",
            color: teal,
          ),
          _metricCard(
            icon: Icons.pending_actions,
            title: "Pending Leaves",
            value: pendingLeave.toString(),
            badge: "LIVE",
            subtitle: "Requests waiting",
            color: teal,
          ),
        ],
      ),
    );
  }

  Widget _metricCard({
    required IconData icon,
    required String title,
    required String value,
    required String badge,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      width: 250,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 30),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          Text(
            title,
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.green, fontSize: 11),
          ),
        ],
      ),
    );
  }

  // -----------------------------------------------------------
  // SMALL CARDS
  // -----------------------------------------------------------
  Widget _smallCards() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _smallCard(Icons.receipt_long, "Recent Payslip", "January 2025"),
          const SizedBox(width: 14),
          _smallCard(Icons.beach_access, "Upcoming Holiday", "Republic Day"),
          const SizedBox(width: 14),
          _smallCard(Icons.access_time, "Today's Status", "Present"),
          const SizedBox(width: 14),
          _smallCard(
            Icons.list_alt,
            "Pending Requests",
            "$pendingLeave Pending",
          ),
        ],
      ),
    );
  }

  Widget _smallCard(IconData icon, String title, String subtitle) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 16),
      child: Card(
        elevation: 0.5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(icon, color: Colors.teal, size: 26),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------------------------------------------
  // CHARTS (Static sample)
  // -----------------------------------------------------------
  Widget _chartsRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _attendanceTrendChart()),
        const SizedBox(width: 16),
        Expanded(child: _leaveSummaryChart()),
      ],
    );
  }

  Widget _attendanceTrendChart() {
    const teal = Color(0xFF00796B);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Attendance Trend",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Text(
              "Monthly attendance rate",
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  minY: 70,
                  maxY: 100,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 5,
                  ),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 10,
                        getTitlesWidget: (v, _) => Text(
                          "${v.toInt()}%",
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (v, _) {
                          const months = [
                            "Aug",
                            "Sep",
                            "Oct",
                            "Nov",
                            "Dec",
                            "Jan",
                          ];
                          int i = v.toInt();
                          return i >= 0 && i < months.length
                              ? Text(
                                  months[i],
                                  style: const TextStyle(fontSize: 10),
                                )
                              : const SizedBox();
                        },
                      ),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      color: teal,
                      barWidth: 3,
                      spots: const [
                        FlSpot(0, 91),
                        FlSpot(1, 93),
                        FlSpot(2, 88),
                        FlSpot(3, 95),
                        FlSpot(4, 96),
                        FlSpot(5, 97),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _leaveSummaryChart() {
    const teal = Color(0xFF00796B);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Leave Summary",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: PieChart(
                PieChartData(
                  centerSpaceRadius: 50,
                  sections: [
                    PieChartSectionData(
                      color: teal,
                      value: 8,
                      title: "Used",
                      radius: 45,
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                    PieChartSectionData(
                      color: Colors.tealAccent,
                      value: 12,
                      title: "Available",
                      radius: 40,
                      titleStyle: const TextStyle(
                        color: Colors.black87,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Used: 8 days\nAvailable: 12 days\nTotal: 20 days",
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  // -----------------------------------------------------------
  // RECENT ACTIVITY + QUICK ACTIONS
  // -----------------------------------------------------------
  Widget _recentAndActions() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _recentActivity()),
        const SizedBox(width: 16),
        SizedBox(width: 300, child: _quickActions()),
      ],
    );
  }

  Widget _recentActivity() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Recent Activity",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            _activityItem(
              Icons.check_circle,
              Colors.green,
              "Attendance marked",
              "09:05 AM",
            ),
            _activityItem(
              Icons.task_alt,
              Colors.teal,
              "Leave approved",
              "25-26 Jan",
            ),
            _activityItem(
              Icons.notifications_active,
              Colors.orange,
              "Meeting reminder",
              "Today 3 PM",
            ),
          ],
        ),
      ),
    );
  }

  Widget _activityItem(IconData icon, Color c, String title, String sub) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: c, size: 28),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(
                sub,
                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickActions() {
    const teal = Color(0xFF00796B);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Quick Actions",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            _qBtn(Icons.list_alt, "View Attendance Records", teal),
            const SizedBox(height: 10),
            _qBtn(Icons.calendar_today, "My Leave Requests", teal),
            const SizedBox(height: 10),
            _qBtn(Icons.people, "View Employee List", teal),
          ],
        ),
      ),
    );
  }

  Widget _qBtn(IconData icon, String text, Color c) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: c, size: 20),
      label: Text(text, style: TextStyle(color: c, fontSize: 13)),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: c),
        minimumSize: const Size(double.infinity, 45),
      ),
    );
  }

  // -----------------------------------------------------------
  // EVENTS
  // -----------------------------------------------------------
  Widget _upcomingEvents() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _event(Icons.cake, "Team Birthday", "Priya - Jan 20"),
              _event(Icons.event, "Next Holiday", "Republic Day"),
              _event(Icons.emoji_events, "Company Meet", "Feb 5"),
              const SizedBox(width: 16),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  textStyle: const TextStyle(fontSize: 13),
                ),
                child: const Text("View Calendar"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _event(IconData i, String t, String s) {
    return Container(
      width: 240,
      margin: const EdgeInsets.only(right: 16),
      child: Row(
        children: [
          Icon(i, color: Colors.teal, size: 28),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(
                s,
                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
