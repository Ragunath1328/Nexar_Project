// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class ManagerProfilePage extends StatefulWidget {
  const ManagerProfilePage({super.key});

  @override
  State<ManagerProfilePage> createState() => _ManagerProfilePageState();
}

class _ManagerProfilePageState extends State<ManagerProfilePage> {
  final Color tealColor = const Color(0xFF00796B);

  /// 🔥 Dummy profile data (UI only)
  Map<String, dynamic> dummyProfile = {
    "full_name": "Ramesh Kumar",
    "first_name": "Ramesh",
    "last_name": "Kumar",
    "email": "ramesh.kumar@example.com",
    "phone": "+65 9876 5432",
    "department": "Operations",
    "company": "Nexar Logistics",
    "designation": "HR Manager",
    "role": "Manager",
    "timezone": "Asia/Singapore",
    "profile_image_path": "", // keep empty for initial avatar
  };

  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "My Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : _buildBody(dummyProfile),
    );
  }

  // ----------------------------------------------------------------
  // MAIN BODY UI
  // ----------------------------------------------------------------
  Widget _buildBody(Map<String, dynamic> data) {
    const Color teal = Color(0xFF00796B);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // PROFILE HEADER
          Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: teal.withOpacity(0.15),
                backgroundImage:
                    (data["profile_image_path"] != null &&
                        data["profile_image_path"] != "")
                    ? NetworkImage(data["profile_image_path"])
                    : null,
                child:
                    (data["profile_image_path"] == null ||
                        data["profile_image_path"] == "")
                    ? Text(
                        (data["first_name"] ?? "-")
                            .toString()
                            .substring(0, 1)
                            .toUpperCase(),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 16),

              // NAME + DESIGNATION
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data["full_name"] ?? "-",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    data["designation"] ?? "-",
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          // PERSONAL INFO
          _sectionTitle("Personal Information"),
          _infoCard(
            items: {
              "Full Name": data["full_name"] ?? "-",
              "Email": data["email"] ?? "-",
              "Phone": data["phone"] ?? "-",
              "Department": data["department"] ?? "-",
              "Company": data["company"] ?? "-",
            },
          ),

          const SizedBox(height: 20),

          // EMPLOYMENT DETAILS
          _sectionTitle("Employment Details"),
          _infoCard(
            items: {
              "Designation": data["designation"] ?? "-",
              "Role": data["role"] ?? "-",
              "Timezone": data["timezone"] ?? "-",
            },
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------------
  // SECTION TITLE
  // ----------------------------------------------------------------
  Widget _sectionTitle(String title) {
    return Row(
      children: [
        const Icon(Icons.info, color: Color(0xFF00796B)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            color: Color(0xFF00796B),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------------
  // INFO CARD
  // ----------------------------------------------------------------
  Widget _infoCard({required Map<String, String> items}) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: items.entries.map((e) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(e.key),
                  Text(
                    e.value,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
