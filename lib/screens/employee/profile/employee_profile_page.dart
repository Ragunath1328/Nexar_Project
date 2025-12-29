// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/employee_profile_provider.dart';
import '../../../widgets/side_drawer_employee.dart';
import '../../../widgets/back_button_global.dart';

class EmployeeProfilePage extends StatefulWidget {
  const EmployeeProfilePage({super.key});

  @override
  State<EmployeeProfilePage> createState() => _EmployeeProfilePageState();
}

class _EmployeeProfilePageState extends State<EmployeeProfilePage> {
  final Color teal = const Color(0xFF00796B);

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;

      Provider.of<EmployeeProfileProvider>(
        context,
        listen: false,
      ).loadProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EmployeeProfileProvider>(context);
    final data = provider.profile;

    return Scaffold(
      drawer: const SideDrawerEmployee(),
      appBar: AppBar(
        backgroundColor: teal,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Employee Profile",
          style: TextStyle(color: Colors.white),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: GlobalBackButton(),
          ),
        ],
      ),
      body: provider.loading
          ? const Center(child: CircularProgressIndicator())
          : _buildBody(data),
    );
  }

  // MAIN BODY
  Widget _buildBody(Map<String, dynamic> p) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _headerSection(p),
          const SizedBox(height: 20),

          _sectionTitle(Icons.person, "Personal Information"),
          const SizedBox(height: 10),
          _personalInfoCard(p),

          const SizedBox(height: 20),

          _sectionTitle(Icons.work, "Employment Details"),
          const SizedBox(height: 10),
          _employmentInfoCard(p),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // HEADER
  Widget _headerSection(Map<String, dynamic> p) {
    final fullName = p["full_name"] ?? "-";
    final initials = fullName.isNotEmpty ? fullName[0].toUpperCase() : "-";

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _boxDecoration(),
      child: Row(
        children: [
          CircleAvatar(
            radius: 45,
            backgroundColor: Colors.grey.shade300,
            child: Text(
              initials,
              style: const TextStyle(fontSize: 40, color: Colors.black87),
            ),
          ),
          const SizedBox(width: 16),

          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fullName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),

                Text(
                  p["designation"] ?? "-",
                  style: const TextStyle(color: Colors.black54),
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 4),

                Text(
                  p["employee_id"]?.toString() ?? "-",
                  style: TextStyle(
                    color: Colors.pink.shade600,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SECTION TITLE
  Widget _sectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: teal, size: 22),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  // PERSONAL INFO CARD
  Widget _personalInfoCard(Map<String, dynamic> p) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _boxDecoration(),
      child: Column(
        children: [
          _infoRow("Full Name", p["full_name"]),
          _infoRow("Email", p["email"]),
          _infoRow("Phone", p["phone"]),
          _infoRow("NRIC / Passport", p["nric"] ?? p["passport"]),
          _infoRow("Gender", p["gender"]),
          _infoRow("Date of Birth", p["date_of_birth"]),
          _infoRow("Nationality", p["nationality"]),
          _infoRow("Location", p["location"]),
        ],
      ),
    );
  }

  // EMPLOYMENT INFO CARD
  Widget _employmentInfoCard(Map<String, dynamic> p) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _boxDecoration(),
      child: Column(
        children: [
          _infoRow("Designation", p["designation"]),
          _infoRow("Department", p["department"]),
          _infoRow("Hire Date", p["joining_date"]),
          _infoRow("Employment Type", p["employment_type"]),
          _infoRow("Work Permit", p["work_permit_type"]),
          _infoRow("Work Permit Expiry", p["work_permit_expiry"]),
          _infoRow("Manager", p["manager_name"]),
          _infoRow("Timezone", p["timezone"]),
        ],
      ),
    );
  }

  // SAFE ROW UI
  Widget _infoRow(String title, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Flexible(
            flex: 1,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            flex: 1,
            child: Text(
              (value == null || value.toString().isEmpty)
                  ? "-"
                  : value.toString(),
              style: const TextStyle(color: Colors.black54),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // DECORATION
  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade300),
    );
  }
}
