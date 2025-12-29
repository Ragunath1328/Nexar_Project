// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../logic/employee_profile_provider.dart';
import '../../logic/attendance_provider.dart';
import '../../../../core/widgets/error_popup.dart';
import '../../../../core/widgets/success_popup.dart';

class EmployeeMarkOTPage extends StatefulWidget {
  const EmployeeMarkOTPage({super.key});

  @override
  State<EmployeeMarkOTPage> createState() => _EmployeeMarkOTPageState();
}

class _EmployeeMarkOTPageState extends State<EmployeeMarkOTPage> {
  // 🎨 Colors
  final Color appBarGreen = const Color(0xFF00796B);
  final Color bg = const Color(0xFFF4F6F8);
  final Color card = Colors.white;
  final Color accent = const Color(0xFF5E35B1);

  // Date & Time
  DateTime otDate = DateTime.now();
  TimeOfDay? inTime;
  TimeOfDay? outTime;

  String? otType; // Hour | Trip

  final TextEditingController otHoursCtrl = TextEditingController();
  final TextEditingController otTripCtrl = TextEditingController();
  final TextEditingController notesCtrl = TextEditingController();

  int hourCharge = 12;
  int tripCharge = 20;

  final List<int> hourRates = [10, 12, 15];
  final List<int> tripRates = [20, 30, 40, 120];

  String currentTime = "";
  Timer? timer;

  @override
  void initState() {
    super.initState();
    _updateClock();
    timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateClock());
  }

  @override
  void dispose() {
    timer?.cancel();
    otHoursCtrl.dispose();
    otTripCtrl.dispose();
    notesCtrl.dispose();
    super.dispose();
  }

  void _updateClock() {
    final now = DateTime.now();
    setState(() {
      currentTime =
          "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
    });
  }

  String _fmtDate(DateTime d) =>
      "${d.day.toString().padLeft(2, '0')}-${d.month.toString().padLeft(2, '0')}-${d.year}";
  String _fmtTime(TimeOfDay? t) => t == null ? "--:--" : t.format(context);

  int get hourTotal => (int.tryParse(otHoursCtrl.text) ?? 0) * hourCharge;
  int get tripTotal => (int.tryParse(otTripCtrl.text) ?? 0) * tripCharge;

  // ================= PICKERS =================
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: otDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) setState(() => otDate = picked);
  }

  Future<void> _pickInTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => inTime = picked);
  }

  Future<void> _pickOutTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => outTime = picked);
  }

  // ================= SUBMIT =================
  Future<void> _submitOT() async {
    if (otType == null) {
      ErrorPopup.show(context, "Please select OT Type");
      return;
    }

    final double qty = otType == "Hour"
        ? (double.tryParse(otHoursCtrl.text) ?? 0)
        : (double.tryParse(otTripCtrl.text) ?? 0);

    if (qty <= 0) {
      ErrorPopup.show(context, "Please enter valid value");
      return;
    }

    final profile = context.read<EmployeeProfileProvider>();
    final attendance = context.read<AttendanceProvider>();

    final ok = await attendance.markOT(
      empId: profile.employeeId ?? 0,
      date:
          "${otDate.year}-${otDate.month.toString().padLeft(2, '0')}-${otDate.day.toString().padLeft(2, '0')}",
      typeId: otType == "Hour" ? 1 : 2,
      quantity: qty,
      notes: notesCtrl.text.trim(),
      inTime: inTime != null
          ? "${inTime!.hour.toString().padLeft(2, '0')}:${inTime!.minute.toString().padLeft(2, '0')}"
          : null,
      outTime: outTime != null
          ? "${outTime!.hour.toString().padLeft(2, '0')}:${outTime!.minute.toString().padLeft(2, '0')}"
          : null,
      token: profile.token,
    );

    if (!mounted) return;

    if (ok) {
      SuccessPopup.show(context, "OT Marked Successfully");
      setState(() {
        otType = null;
        inTime = null;
        outTime = null;
        otHoursCtrl.clear();
        otTripCtrl.clear();
        notesCtrl.clear();
      });
    } else {
      ErrorPopup.show(context, attendance.errorMessage ?? "Failed");
    }
  }

  // ================= CARD =================
  Widget _sectionCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  // ================= CALC ROW =================
  Widget _calcRow({
    required TextEditingController controller,
    required int rate,
    required List<int> rates,
    required ValueChanged<int> onRateChange,
    required int total,
  }) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              hintText: "Enter",
              border: OutlineInputBorder(),
              isDense: true,
            ),
            onChanged: (_) => setState(() {}),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: DropdownButtonFormField<int>(
            initialValue: rate,
            items: rates
                .map(
                  (e) => DropdownMenuItem<int>(
                    value: e,
                    child: Text(
                      e.toString(),
                      style: const TextStyle(color: Colors.black),
                    ),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => onRateChange(v!)),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              isDense: true,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            total.toString(),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: accent,
            ),
          ),
        ),
      ],
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    final profile = context.watch<EmployeeProfileProvider>();

    return Scaffold(
      backgroundColor: bg,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔷 HEADER
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3949AB), Color(0xFF00897B)],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.flash_on, color: Colors.white),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "Overtime Attendance",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        profile.profile["full_name"] ?? "Employee",
                        style: const TextStyle(color: Colors.white70),
                      ),
                      Text(
                        currentTime,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 🔹 OT TYPE + CALC
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("OT Type"),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    initialValue: otType,
                    hint: const Text("Select OT Type"),
                    items: const [
                      DropdownMenuItem(
                        value: "Hour",
                        child: Text("Hour Based OT"),
                      ),
                      DropdownMenuItem(
                        value: "Trip",
                        child: Text("Trip Based OT"),
                      ),
                    ],
                    onChanged: (v) {
                      setState(() {
                        otType = v;
                        otHoursCtrl.clear();
                        otTripCtrl.clear();
                      });
                    },
                  ),

                  const SizedBox(height: 14),

                  /// ✅ HEADER ROW (THIS IS WHAT YOU ASKED)
                  if (otType != null)
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            otType == "Hour" ? "Hours OT" : "Trip OT",
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            "OT Charges/Hour",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            "Total",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: 8),

                  if (otType == "Hour")
                    _calcRow(
                      controller: otHoursCtrl,
                      rate: hourCharge,
                      rates: hourRates,
                      onRateChange: (v) => hourCharge = v,
                      total: hourTotal,
                    ),

                  if (otType == "Trip")
                    _calcRow(
                      controller: otTripCtrl,
                      rate: tripCharge,
                      rates: tripRates,
                      onRateChange: (v) => tripCharge = v,
                      total: tripTotal,
                    ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 🔹 DATE & TIME
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("OT Date"),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: _pickDate,
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.calendar_today),
                        border: OutlineInputBorder(),
                      ),
                      child: Text(_fmtDate(otDate)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: _pickInTime,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: "In Time",
                              border: OutlineInputBorder(),
                            ),
                            child: Text(_fmtTime(inTime)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: InkWell(
                          onTap: _pickOutTime,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: "Out Time",
                              border: OutlineInputBorder(),
                            ),
                            child: Text(_fmtTime(outTime)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 🔹 NOTES
            TextField(
              controller: notesCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "OT reason / remarks",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // 🔹 SUBMIT
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: appBarGreen),
                onPressed: _submitOT,
                child: const Text(
                  "SUBMIT OT",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
