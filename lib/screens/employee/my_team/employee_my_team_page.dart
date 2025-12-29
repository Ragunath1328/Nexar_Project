// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/auth_provider.dart';
import '../../../providers/employee_team_provider.dart';
import '../../../widgets/side_drawer_employee.dart';

class EmployeeMyTeamPage extends StatefulWidget {
  const EmployeeMyTeamPage({super.key});

  @override
  State<EmployeeMyTeamPage> createState() => _EmployeeMyTeamPageState();
}

class _EmployeeMyTeamPageState extends State<EmployeeMyTeamPage> {
  final Color tealColor = const Color(0xFF00796B);

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final auth = Provider.of<AuthProvider>(context, listen: false);
      final team = Provider.of<EmployeeTeamProvider>(context, listen: false);

      if (auth.token != null && auth.token!.isNotEmpty) {
        team.setToken(auth.token!);
        team.loadMyTeam();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final teamProvider = Provider.of<EmployeeTeamProvider>(context);
    final teamList = teamProvider.team;

    return Scaffold(
      drawer: const SideDrawerEmployee(),
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: tealColor,
        title: const Text(
          "My Team",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SafeArea(
        child: teamProvider.loading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "My Team",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                        _membersPill(teamList.length),
                      ],
                    ),

                    const SizedBox(height: 10),
                    const Text(
                      "Connect and collaborate with your team members",
                      style: TextStyle(fontSize: 15, color: Colors.black54),
                    ),

                    const SizedBox(height: 20),

                    // TEAM LIST
                    ...teamList.map((member) {
                      final fullName = member["full_name"] ?? "-";
                      final initials = fullName.isNotEmpty
                          ? fullName.substring(0, 1).toUpperCase()
                          : "U";

                      return Column(
                        children: [
                          _teamMemberCard(
                            initials: initials,
                            name: fullName,
                            employeeCode: member["employee_code"] ?? "-",
                            role: member["designation"] ?? "-",
                            department: member["department"] ?? "-",
                          ),
                          const SizedBox(height: 20),
                        ],
                      );
                    // ignore: unnecessary_to_list_in_spreads
                    }).toList(),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _membersPill(int total) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: tealColor),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Icon(Icons.groups, color: tealColor, size: 18),
          const SizedBox(width: 6),
          Text(
            "$total Members",
            style: TextStyle(color: tealColor, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _teamMemberCard({
    required String initials,
    required String name,
    required String employeeCode,
    required String role,
    required String department,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(14),
              ),
              gradient: LinearGradient(
                colors: [tealColor, tealColor.withOpacity(0.7)],
              ),
            ),
            child: Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,
                child: Text(
                  initials,
                  style: TextStyle(
                    fontSize: 28,
                    color: tealColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          // DETAILS
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  employeeCode,
                  style: TextStyle(
                    fontSize: 12,
                    color: tealColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(role),
                const SizedBox(height: 6),
                Text(department),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
