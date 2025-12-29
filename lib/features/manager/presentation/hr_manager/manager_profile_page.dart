// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../logic/profile_provider.dart';
import '../widgets/side_drawer_manager.dart';

class ManagerProfilePage extends StatefulWidget {
  const ManagerProfilePage({super.key});

  @override
  State<ManagerProfilePage> createState() => _ManagerProfilePageState();
}

class _ManagerProfilePageState extends State<ManagerProfilePage> {
  final Color tealColor = const Color(0xFF00796B);

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      Provider.of<ProfileProvider>(context, listen: false).loadManagerProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    final data = provider.profile;
    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,
        iconTheme: const IconThemeData(color: Colors.white, size: 20),
        title: Text(
          // Removed const
          "My Profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),

      body: provider.loading
          ? const Center(child: CircularProgressIndicator())
          : (data.isEmpty
                ? const Center(child: Text("No profile data found"))
                : _buildBody(data)),
    );
  }

  // ----------------------------------------------------------------
  // MAIN BODY UI
  // ----------------------------------------------------------------
  Widget _buildBody(Map<String, dynamic> data) {
    const Color teal = Color(0xFF00796B);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // PROFILE HEADER
          Row(
            children: [
              CircleAvatar(
                radius: 36,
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
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 12),

              // NAME + DESIGNATION
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data["full_name"] ?? "-",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    data["designation"] ?? "-",
                    style: const TextStyle(color: Colors.black54, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 16),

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

          const SizedBox(height: 16),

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
        Icon(Icons.info, color: const Color(0xFF00796B), size: 18),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: items.entries.map((e) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(e.key, style: const TextStyle(fontSize: 11)),
                  Text(
                    e.value,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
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
