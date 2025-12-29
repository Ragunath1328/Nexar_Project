// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/employee_profile_provider.dart';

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

  Widget _sectionCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  // ===============================
  // 🔥 CALC ROW — DROPDOWN FIXED
  // ===============================
  Widget _calcRow({
    required TextEditingController controller,
    required int rate,
    required List<int> rates,
    required ValueChanged<int> onRateChange,
    required int total,
  }) {
    return Row(
      children: [
        /// INPUT
        Expanded(
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            style: const TextStyle(color: Colors.black),
            decoration: const InputDecoration(
              hintText: "En",
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
        ),

        const SizedBox(width: 12),

        /// 🔥 DROPDOWN (BLACK TEXT GUARANTEED)
        Expanded(
          child: Material(
            type: MaterialType.transparency,
            child: Theme(
              data: Theme.of(context).copyWith(
                canvasColor: Colors.white,
                textTheme: const TextTheme(
                  titleMedium: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              child: DropdownButtonFormField<int>(
                value: rate,
                isExpanded: true,
                dropdownColor: Colors.white,
                icon: const Icon(Icons.arrow_drop_down, color: Colors.black54),

                // Selected value text
                selectedItemBuilder: (context) {
                  return rates.map((r) {
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        r.toString(),
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList();
                },

                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                ),

                items: rates.map((r) {
                  return DropdownMenuItem<int>(
                    value: r,
                    child: Text(
                      r.toString(),
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }).toList(),

                onChanged: (val) {
                  if (val != null) {
                    setState(() => onRateChange(val));
                  }
                },
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        /// TOTAL
        Expanded(
          child: Text(
            total.toString(),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: accent,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }

  // ===============================
  // UI
  // ===============================
  @override
  Widget build(BuildContext context) {
    final profile = context.watch<EmployeeProfileProvider>();

    return Scaffold(
      backgroundColor: bg,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// HEADER
            Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(26),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3949AB), Color(0xFF00897B)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.flash_on, color: Colors.white),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Text(
                      "Overtime Attendance",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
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

            /// OT TYPE
            _sectionCard(
              child: DropdownButtonFormField<String>(
                initialValue: otType,
                dropdownColor: Colors.white,
                style: const TextStyle(color: Colors.black),
                hint: const Text("Select OT Type"),
                items: const [
                  DropdownMenuItem(
                    value: "Hour",
                    child: Text(
                      "Hour Based OT",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  DropdownMenuItem(
                    value: "Trip",
                    child: Text(
                      "Trip Based OT",
                      style: TextStyle(color: Colors.black),
                    ),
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
            ),

            const SizedBox(height: 16),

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

            const SizedBox(height: 20),

            /// DATE & TIME
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("OT Date"),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: _pickDate,
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        suffixIcon: Icon(Icons.calendar_today),
                        border: OutlineInputBorder(),
                      ),
                      child: Text(
                        _fmtDate(otDate),
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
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
                            child: Text(
                              _fmtTime(inTime),
                              style: const TextStyle(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InkWell(
                          onTap: _pickOutTime,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: "Out Time",
                              border: OutlineInputBorder(),
                            ),
                            child: Text(
                              _fmtTime(outTime),
                              style: const TextStyle(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// NOTES
            TextField(
              controller: notesCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "OT reason / remarks",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            /// SUBMIT
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: appBarGreen),
                onPressed: () {},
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
