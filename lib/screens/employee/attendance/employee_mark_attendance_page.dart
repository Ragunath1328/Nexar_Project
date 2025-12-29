// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

import '../../../providers/employee_profile_provider.dart';

enum AttendanceState { notStarted, working, breakTime, completed }

class EmployeeMarkAttendancePage extends StatefulWidget {
  const EmployeeMarkAttendancePage({super.key});

  @override
  State<EmployeeMarkAttendancePage> createState() =>
      _EmployeeMarkAttendancePageState();
}

class _EmployeeMarkAttendancePageState extends State<EmployeeMarkAttendancePage>
    with SingleTickerProviderStateMixin {
  AttendanceState state = AttendanceState.notStarted;

  DateTime? lastCompletedDate;
  Position? clockInPosition;

  late Timer _timer;
  DateTime now = DateTime.now();

  final List<Map<String, String>> activity = [];
  bool isProcessing = false;

  // 🔥 Button Animation
  late AnimationController _btnController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 160),
      lowerBound: 0.92,
      upperBound: 1.0,
    )..value = 1.0;

    _scaleAnim = CurvedAnimation(
      parent: _btnController,
      curve: Curves.easeOutBack,
    );

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        now = DateTime.now().toUtc();
        _checkForNextDayReset();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _btnController.dispose();
    super.dispose();
  }

  void _checkForNextDayReset() {
    if (lastCompletedDate == null) return;

    final bool isNextDay =
        now.year != lastCompletedDate!.year ||
        now.month != lastCompletedDate!.month ||
        now.day != lastCompletedDate!.day;

    if (isNextDay) {
      state = AttendanceState.notStarted;
      activity.clear();
      lastCompletedDate = null;
      clockInPosition = null;
    }
  }

  Future<bool> _ensureGpsAndPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      _showError("Location permission is required to clock in.");
      return false;
    }

    if (!await Geolocator.isLocationServiceEnabled()) {
      await Geolocator.openLocationSettings();
      return false;
    }

    clockInPosition = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
      timeLimit: const Duration(seconds: 10),
    );

    return true;
  }

  String _formatTime(DateTime dt) =>
      "${dt.hour.toString().padLeft(2, '0')}:"
      "${dt.minute.toString().padLeft(2, '0')}:"
      "${dt.second.toString().padLeft(2, '0')}";

  String _formatDate(DateTime dt) => "${dt.day}-${dt.month}-${dt.year}";

  void _addActivity(String label) {
    activity.add({"label": label, "time": _formatTime(now)});
  }

  void _showError(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), backgroundColor: Colors.red.shade700),
    );
  }

  Future<void> _confirmClockOut() async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Clock Out"),
        content: const Text(
          "You are about to clock out for today.\n\n"
          "You will not be able to clock in again today.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF5F6D),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Yes, Clock Out"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        state = AttendanceState.completed;
        lastCompletedDate = now;
        _addActivity("Clock Out");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color breakColor = Color(0xFFF9A825);

    final profile = context.watch<EmployeeProfileProvider>();
    final String userName =
        profile.profile["full_name"] ?? profile.profile["name"] ?? "Employee";

    final bool alreadyCompletedToday =
        state == AttendanceState.completed && lastCompletedDate != null;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),

            /// 🔹 WELCOME CARD
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F4C5C), Color(0xFF3CA6A6)],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Welcome back 👋",
                          style: TextStyle(color: Colors.white70, fontSize: 20),
                        ),
                        Text(
                          userName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _formatDate(now),
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white70,
                        ),
                      ),
                      Text(
                        _formatTime(now),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "UTC",
                        style: TextStyle(color: Colors.white70, fontSize: 17),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            /// 🔥 ANIMATED 3D CLOCK BUTTON
            GestureDetector(
              onTapDown: (_) => _btnController.reverse(),
              onTapUp: (_) => _btnController.forward(),
              onTapCancel: () => _btnController.forward(),
              onTap: (alreadyCompletedToday || isProcessing)
                  ? null
                  : () async {
                      if (state == AttendanceState.notStarted) {
                        setState(() => isProcessing = true);

                        final ok = await _ensureGpsAndPermission();
                        if (!ok) {
                          setState(() => isProcessing = false);
                          return;
                        }

                        setState(() {
                          state = AttendanceState.working;
                          _addActivity("Clock In");
                          isProcessing = false;
                        });
                      } else if (state == AttendanceState.working) {
                        await _confirmClockOut();
                      } else if (state == AttendanceState.breakTime) {
                        setState(() {
                          state = AttendanceState.working;
                          _addActivity("Break End");
                        });
                      }
                    },
              child: ScaleTransition(
                scale: _scaleAnim,
                child: Container(
                  width: 190,
                  height: 190,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _buttonColor(),
                    boxShadow: [
                      BoxShadow(
                        color: _buttonColor().withOpacity(0.6),
                        blurRadius: 32,
                        offset: const Offset(0, 20),
                      ),
                      const BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Center(
                    child: isProcessing
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _buttonText(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _buttonSubText(),
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔹 BREAK BUTTON
            if (state == AttendanceState.working)
              GestureDetector(
                onTap: () {
                  setState(() {
                    state = AttendanceState.breakTime;
                    _addActivity("Break Start");
                  });
                },
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: breakColor,
                    boxShadow: [
                      BoxShadow(
                        color: breakColor.withOpacity(0.4),
                        blurRadius: 14,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.coffee, color: Colors.white),
                        SizedBox(height: 4),
                        Text(
                          "BREAK",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 20),

            /// 🔹 TODAY ACTIVITY
            if (activity.isNotEmpty)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Today Activity",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...activity.map(
                      (e) => ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(
                          Icons.access_time,
                          color: Colors.teal,
                        ),
                        title: Text(e["label"]!),
                        trailing: Text(
                          e["time"]!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _buttonColor() {
    switch (state) {
      case AttendanceState.notStarted:
        return const Color(0xFF00796B);
      case AttendanceState.breakTime:
        return const Color(0xFF1565C0);
      case AttendanceState.working:
        return const Color(0xFFFF5F6D);
      case AttendanceState.completed:
        return Colors.grey;
    }
  }

  String _buttonText() {
    switch (state) {
      case AttendanceState.notStarted:
        return "CLOCK IN";
      case AttendanceState.working:
        return "CLOCK OUT";
      case AttendanceState.breakTime:
        return "RESUME";
      case AttendanceState.completed:
        return "DONE";
    }
  }

  String _buttonSubText() {
    switch (state) {
      case AttendanceState.notStarted:
        return "Start your day";
      case AttendanceState.working:
        return "End your shift";
      case AttendanceState.breakTime:
        return "Back to work";
      case AttendanceState.completed:
        return "See you tomorrow";
    }
  }
}
