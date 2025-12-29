// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../widgets/side_drawer_manager.dart';

class AddEmployeePage extends StatefulWidget {
  const AddEmployeePage({super.key});

  @override
  State<AddEmployeePage> createState() => _AddEmployeePageState();
}

class _AddEmployeePageState extends State<AddEmployeePage> {
  final Color tealColor = const Color(0xFF00796B);
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final Map<String, dynamic> form = {};

  // DATE FIELDS
  DateTime? _dob, _hireDate, _wpExpiry, _hazmat, _airport, _psaExpiry;

  String _fmt(DateTime? d) =>
      d == null ? "" : DateFormat("yyyy-MM-dd").format(d);

  Future<void> _pickDate(Function(DateTime) setDate) async {
    DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1970),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => setDate(picked));
    }
  }

  // -----------------------------------------
  // SAVE → UI ONLY (NO API)
  // -----------------------------------------
  Future<void> _onSave() async {
    if (!_formKey.currentState!.validate()) return;

    // Fill date fields
    form["dob"] = _fmt(_dob);
    form["hire_date"] = _fmt(_hireDate);
    form["work_permit_expiry"] = _fmt(_wpExpiry);
    form["hazmat_expiry"] = _fmt(_hazmat);
    form["airport_expiry"] = _fmt(_airport);
    form["psa_expiry"] = _fmt(_psaExpiry);

    // UI-ONLY Response (no backend)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Employee added successfully! (UI only)"),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context);
  }

  // -----------------------------------------
  // PAGE UI
  // -----------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideDrawerManager(),
      appBar: AppBar(
        backgroundColor: tealColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white, size: 24),
        title: const Text(
          "Add Employee",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 24,
          ),
        ),
      ),

      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionHeader(Icons.person, "Personal Information"),

                _input("first_name", "First Name *", required: true),
                _input("last_name", "Last Name *", required: true),
                _input("email", "Email"),
                _input("phone", "Phone"),
                _dateField("dob", "Date of Birth", _dob, (v) => _dob = v),

                _dropdown("gender", "Gender", ["Male", "Female", "Other"]),
                _dropdown("nationality", "Nationality", [
                  "Singaporean",
                  "Indian",
                  "Malaysian",
                  "Other",
                ]),

                const SizedBox(height: 20),
                _sectionHeader(Icons.work, "Employment Details"),

                _dropdown("company", "Company *", [
                  "Company A",
                  "Company B",
                ], required: true),
                _dropdown("designation", "Designation *", [
                  "Driver",
                  "Manager",
                ], required: true),
                _dropdown("role", "User Role *", [
                  "Admin",
                  "Employee",
                ], required: true),

                _dateField(
                  "hire_date",
                  "Hire Date *",
                  _hireDate,
                  (v) => _hireDate = v,
                  required: true,
                ),

                _dropdown("employment_type", "Employment Type *", [
                  "Full-time",
                  "Part-time",
                ], required: true),

                _dropdown("wp_type", "Work Permit Type *", [
                  "SPass",
                  "EPass",
                  "Work Permit",
                ], required: true),

                _input("wp_no", "Work Permit Number"),
                _dateField(
                  "wp_expiry",
                  "Work Permit Expiry",
                  _wpExpiry,
                  (v) => _wpExpiry = v,
                ),

                const SizedBox(height: 20),
                _sectionHeader(Icons.attach_money, "Payroll Configuration"),

                _input(
                  "basic_salary",
                  "Basic Salary *",
                  required: true,
                  keyboard: TextInputType.number,
                ),
                _input(
                  "allowance",
                  "Monthly Allowance",
                  initial: "0",
                  keyboard: TextInputType.number,
                ),

                const SizedBox(height: 20),
                _sectionHeader(
                  Icons.verified,
                  "Certifications & Pass Renewals",
                ),

                _dateField(
                  "hazmat_expiry",
                  "HAZMAT Expiry",
                  _hazmat,
                  (v) => _hazmat = v,
                ),
                _dateField(
                  "airport_expiry",
                  "Airport Pass Expiry",
                  _airport,
                  (v) => _airport = v,
                ),
                _input("psa_pass_no", "PSA PASS NO"),
                _dateField(
                  "psa_expiry",
                  "PSA PASS Expiry",
                  _psaExpiry,
                  (v) => _psaExpiry = v,
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: tealColor),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                "Cancel",
                style: TextStyle(color: tealColor, fontSize: 18),
              ),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: _onSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: tealColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Add Employee",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -----------------------------------------
  // UI HELPERS
  // -----------------------------------------
  Widget _sectionHeader(IconData icon, String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      color: tealColor,
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _input(
    String key,
    String label, {
    bool required = false,
    String? initial,
    int maxLines = 1,
    TextInputType? keyboard,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        initialValue: initial,
        maxLines: maxLines,
        keyboardType: keyboard,
        style: const TextStyle(fontSize: 18),
        validator: required ? (v) => v!.isEmpty ? "Required" : null : null,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 18),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onChanged: (v) => form[key] = v,
      ),
    );
  }

  Widget _dropdown(
    String key,
    String label,
    List<String> items, {
    bool required = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        style: const TextStyle(fontSize: 18, color: Colors.black87),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 18),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        validator: required ? (v) => v == null ? "Required" : null : null,
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e, style: const TextStyle(fontSize: 18)),
              ),
            )
            .toList(),
        onChanged: (v) => form[key] = v,
      ),
    );
  }

  Widget _dateField(
    String key,
    String label,
    DateTime? value,
    Function(DateTime) setDate, {
    bool required = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        readOnly: true,
        style: const TextStyle(fontSize: 18),
        controller: TextEditingController(text: _fmt(value)),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 18),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          suffixIcon: IconButton(
            icon: const Icon(Icons.calendar_month, size: 20),
            onPressed: () => _pickDate(setDate),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        validator: required && value == null ? (_) => "Required" : null,
        onTap: () => _pickDate(setDate),
      ),
    );
  }
}
