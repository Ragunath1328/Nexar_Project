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
        Icon(icon, color: teal),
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
                  decoration: inputStyle(
                    "Start Date *",
                  ).copyWith(suffixIcon: const Icon(Icons.calendar_month)),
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
                  decoration: inputStyle(
                    "End Date *",
                  ).copyWith(suffixIcon: const Icon(Icons.calendar_month)),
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
              Switch(
                value: halfDay,
                activeColor: teal,
                onChanged: (v) => setState(() => halfDay = v),
              ),
              const Text("Half Day"),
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
            decoration: inputStyle("Reason for Leave *"),
          ),
          const SizedBox(height: 10),

          const Text("Attach Document (Optional)"),
          const SizedBox(height: 6),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
            decoration: boxBorder(),
            child: const Text("Choose File (PDF / JPG / PNG)"),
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
            decoration: inputStyle("Emergency Contact"),
          ),
          const SizedBox(height: 10),

          Row(
            children: [
              Switch(
                value: contactable,
                activeColor: teal,
                onChanged: (v) => setState(() => contactable = v),
              ),
              const Text("Available for urgent matters"),
            ],
          ),

          const SizedBox(height: 10),

          TextFormField(
            controller: handoverCtrl,
            maxLines: 3,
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
          style: OutlinedButton.styleFrom(side: BorderSide(color: teal)),
          child: const Text("Cancel"),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: submitLeaveRequest,
          style: ElevatedButton.styleFrom(backgroundColor: teal),
          child: const Text(
            "Submit Request",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  InputDecoration inputStyle(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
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
