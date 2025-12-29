// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../../widgets/side_drawer_manager.dart';

class EmployeeBulkUploadPage extends StatelessWidget {
  const EmployeeBulkUploadPage({super.key});

  @override
  Widget build(BuildContext context) {
    final Color tealColor = const Color(0xFF00796B);
    final Color yellowColor = const Color(0xFFFFD740);
    final Color blueAccent = const Color(0xFF00BCD4);

    return Scaffold(
      drawer: const SideDrawerManager(),

      appBar: AppBar(
        backgroundColor: tealColor,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Employee Bulk Upload",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            label: const Text(
              "Back to Employee List",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Upload multiple employees using Excel template",
              style: TextStyle(color: Colors.black54, fontSize: 16),
            ),
            const SizedBox(height: 20),

            // 💡 HOW TO USE SECTION
            _howToUseSection(blueAccent),

            const SizedBox(height: 30),

            // TWO STEPS
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _stepCard(
                    color: Colors.green,
                    icon: Icons.download_rounded,
                    stepTitle: "Step 1: Download Template",
                    description:
                        "Excel template with all employee fields and sample data.",
                    buttonText: "Download Template",
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Download clicked (UI only)"),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _uploadCard(
                    color: Colors.blue,
                    icon: Icons.upload_rounded,
                    stepTitle: "Step 2: Upload Excel",
                    description:
                        "Upload your filled Excel template to import employees.",
                    buttonText: "Upload File",
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Upload clicked (UI only)"),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // IMPORTANT NOTES
            _importantNotes(yellowColor),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // HOW TO USE SECTION
  // ---------------------------------------------------------
  Widget _howToUseSection(Color color) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: const [
                Icon(Icons.help_outline, color: Colors.white),
                SizedBox(width: 8),
                Text(
                  "How to Use Bulk Upload",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("1. Download Template from Step 1."),
                SizedBox(height: 5),
                Text("2. Fill employee details in Excel."),
                SizedBox(height: 5),
                Text("3. Upload Excel in Step 2."),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // STEP 1 CARD
  // ---------------------------------------------------------
  Widget _stepCard({
    required Color color,
    required IconData icon,
    required String stepTitle,
    required String description,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardBoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 60, color: color),
          const SizedBox(height: 10),
          Text(
            stepTitle,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(description, textAlign: TextAlign.center),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            icon: const Icon(Icons.download, color: Colors.white),
            label: Text(
              buttonText,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // STEP 2 UPLOAD CARD
  // ---------------------------------------------------------
  Widget _uploadCard({
    required Color color,
    required IconData icon,
    required String stepTitle,
    required String description,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardBoxDecoration(),
      child: Column(
        children: [
          Icon(icon, size: 60, color: color),
          const SizedBox(height: 10),
          Text(
            stepTitle,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(description, textAlign: TextAlign.center),
          const SizedBox(height: 14),

          // Fake file input
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Row(
              children: [
                Icon(Icons.file_present, color: Colors.grey),
                SizedBox(width: 8),
                Text("No file chosen", style: TextStyle(color: Colors.black54)),
              ],
            ),
          ),

          const SizedBox(height: 10),
          const Text("Formats: .xlsx, .xls", style: TextStyle(fontSize: 12)),

          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00796B),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            icon: const Icon(Icons.upload_file, color: Colors.white),
            label: Text(
              buttonText,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // IMPORTANT NOTES
  // ---------------------------------------------------------
  Widget _importantNotes(Color color) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            decoration: BoxDecoration(
              color: Colors.amber.shade700,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: const [
                Icon(Icons.warning_amber_outlined, color: Colors.white),
                SizedBox(width: 8),
                Text(
                  "Important Notes",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          // Notes List
          const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _note("Unique fields:", "Employee ID, Email must be unique."),
                _note("Date format:", "YYYY-MM-DD format only."),
                _note("Company code:", "Must exist in the system."),
                _note("User Role:", "Admin / Manager / Employee."),
                _note("Validation:", "Invalid rows will be skipped."),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------
  // CARD DECORATION
  // ---------------------------------------------------------
  BoxDecoration _cardBoxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.12),
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------
// NOTE ITEM
// ---------------------------------------------------------
// ignore: camel_case_types
class _note extends StatelessWidget {
  final String title;
  final String msg;

  const _note(this.title, this.msg);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(fontSize: 18)),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black, fontSize: 14),
                children: [
                  TextSpan(
                    text: title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: " $msg"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
