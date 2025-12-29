// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class RequestLeavePage extends StatefulWidget {
  const RequestLeavePage({super.key});

  @override
  State<RequestLeavePage> createState() => _RequestLeavePageState();
}

class _RequestLeavePageState extends State<RequestLeavePage> {
  final Color teal = const Color(0xFF00796B);

  String? leaveType;
  String? availableBalance;

  DateTime? startDate;
  DateTime? endDate;

  bool halfDay = false;
  bool contactable = true;

  final TextEditingController reasonCtrl = TextEditingController();
  final TextEditingController emergencyCtrl = TextEditingController();
  final TextEditingController handoverCtrl = TextEditingController();

  // -----------------------------
  // DATE PICKERS
  // -----------------------------
  Future<void> pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        startDate = picked;
        if (endDate != null && endDate!.isBefore(startDate!)) {
          endDate = picked;
        }
      });
    }
  }

  Future<void> pickEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: startDate ?? DateTime.now(),
      firstDate: startDate ?? DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => endDate = picked);
    }
  }

  // -----------------------------
  // SUBMIT
  // -----------------------------
  Future<void> submitLeaveRequest() async {
    if (leaveType == null ||
        startDate == null ||
        endDate == null ||
        reasonCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all required fields")),
      );
      return;
    }

    final body = {
      "leave_type": leaveType,
      "start_date": startDate.toString(),
      "end_date": endDate.toString(),
      "half_day": halfDay,
      "reason": reasonCtrl.text,
      "emergency_contact": emergencyCtrl.text,
      "contactable": contactable,
      "handover_notes": handoverCtrl.text,
    };

    debugPrint("📨 Leave Request: $body");

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Leave Request Submitted Successfully")),
    );
  }

  // =============================
  // UI
  // =============================
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sectionTitle(Icons.edit_calendar, "Leave Details"),
          leaveDetailsCard(),

          const SizedBox(height: 20),
          sectionTitle(Icons.article_outlined, "Reason & Documentation"),
          reasonCard(),

          const SizedBox(height: 20),
          sectionTitle(Icons.phone_in_talk, "Contact & Coverage"),
          contactCard(),

          const SizedBox(height: 20),
          sectionTitle(Icons.check_circle_outline, "Request Summary"),
          summaryCard(),

          const SizedBox(height: 20),
          buttonsRow(),
        ],
      ),
    );
  }

  // =============================
  // WIDGETS
  // =============================
  Widget sectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: teal, size: 24),
        const SizedBox(width: 6),
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget leaveDetailsCard() {
    return cardContainer(
      Column(
        children: [
          DropdownButtonFormField(
            decoration: inputStyle("Leave Type *"),
            style: const TextStyle(fontSize: 14, color: Colors.black87),
            items: const [
              DropdownMenuItem(
                value: "Annual Leave",
                child: Text("Annual Leave"),
              ),
              DropdownMenuItem(
                value: "Medical Leave",
                child: Text("Medical Leave"),
              ),
              DropdownMenuItem(value: "Comp-Off", child: Text("Comp-Off")),
            ],
            onChanged: (v) => setState(() => leaveType = v),
          ),
          const SizedBox(height: 10),

          DropdownButtonFormField(
            decoration: inputStyle("Available Balance"),
            style: const TextStyle(fontSize: 14, color: Colors.black87),
            items: const [
              DropdownMenuItem(value: "5 Days", child: Text("5 Days")),
              DropdownMenuItem(value: "2 Days", child: Text("2 Days")),
            ],
            onChanged: (v) => setState(() => availableBalance = v),
          ),
          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  readOnly: true,
                  style: const TextStyle(fontSize: 14),
                  decoration: inputStyle("Start Date *").copyWith(
                    suffixIcon: const Icon(Icons.calendar_month, size: 20),
                  ),
                  onTap: pickStartDate,
                  controller: TextEditingController(
                    text: startDate == null
                        ? ""
                        : "${startDate!.day}-${startDate!.month}-${startDate!.year}",
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextFormField(
                  readOnly: true,
                  style: const TextStyle(fontSize: 14),
                  decoration: inputStyle("End Date *").copyWith(
                    suffixIcon: const Icon(Icons.calendar_month, size: 20),
                  ),
                  onTap: pickEndDate,
                  controller: TextEditingController(
                    text: endDate == null
                        ? ""
                        : "${endDate!.day}-${endDate!.month}-${endDate!.year}",
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              SizedBox(
                width: 48,
                height: 36,
                child: Switch(
                  value: halfDay,
                  activeColor: teal,
                  onChanged: (v) => setState(() => halfDay = v),
                ),
              ),
              const SizedBox(width: 8),
              const Text("Half Day", style: TextStyle(fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }

  Widget reasonCard() {
    return cardContainer(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: reasonCtrl,
            maxLines: 3,
            style: const TextStyle(fontSize: 14),
            decoration: inputStyle("Reason for Leave *"),
          ),
          const SizedBox(height: 10),

          const Text(
            "Attach Document (Optional)",
            style: TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 6),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
            decoration: boxBorder(),
            child: const Text(
              "Choose File (PDF / JPG / PNG)",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }

  Widget contactCard() {
    return cardContainer(
      Column(
        children: [
          TextFormField(
            controller: emergencyCtrl,
            style: const TextStyle(fontSize: 14),
            decoration: inputStyle("Emergency Contact"),
          ),
          const SizedBox(height: 10),

          Row(
            children: [
              SizedBox(
                width: 48,
                height: 36,
                child: Switch(
                  value: contactable,
                  activeColor: teal,
                  onChanged: (v) => setState(() => contactable = v),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                "Available for urgent matters",
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),

          const SizedBox(height: 10),

          TextFormField(
            controller: handoverCtrl,
            maxLines: 3,
            style: const TextStyle(fontSize: 14),
            decoration: inputStyle("Handover Notes"),
          ),
        ],
      ),
    );
  }

  Widget summaryCard() {
    return cardContainer(
      Text(
        "${startDate != null ? "${startDate!.day}-${startDate!.month}-${startDate!.year}" : "--"}"
        "  |  "
        "${endDate != null ? "${endDate!.day}-${endDate!.month}-${endDate!.year}" : "--"}"
        "  |  ${_calculateDays()} days",
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  int _calculateDays() {
    if (startDate == null || endDate == null) return 0;
    return endDate!.difference(startDate!).inDays + 1;
  }

  Widget buttonsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: teal),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text("Cancel", style: TextStyle(fontSize: 14)),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: submitLeaveRequest,
          style: ElevatedButton.styleFrom(
            backgroundColor: teal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text(
            "Submit Request",
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  InputDecoration inputStyle(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(fontSize: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    );
  }

  BoxDecoration boxBorder() {
    return BoxDecoration(
      border: Border.all(color: Colors.grey.shade400),
      borderRadius: BorderRadius.circular(8),
    );
  }

  Widget cardContainer(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: child,
    );
  }
}
