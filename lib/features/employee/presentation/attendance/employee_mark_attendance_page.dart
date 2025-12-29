// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../logic/employee_profile_provider.dart';
import '../../logic/attendance_provider.dart';
import '../../../../core/widgets/success_popup.dart';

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
      if (mounted) {
        setState(() {
          now = DateTime.now(); // Current local time
        });
      }
    });

    Future.microtask(() {
      _loadPersistedState().then((_) => _syncStateWithBackend());
    });
  }

  Future<void> _syncStateWithBackend() async {
    try {
      final profile = context.read<EmployeeProfileProvider>();
      final attendance = context.read<AttendanceProvider>();
      final empId = profile.employeeId;
      if (empId == null || empId == 0) return;

      final records = await attendance.fetchAttendanceRecords(
        empId,
        token: profile.token,
      );

      if (records.isNotEmpty) {
        // Find today's record
        final todayStr = _formatDateBackend(now);
        final todayRecord = records.firstWhere(
          (r) => r["date"] == todayStr,
          orElse: () => null,
        );

        if (todayRecord != null) {
          final String todayDate = todayRecord["date"];
          setState(() {
            if (todayRecord["clock_out"] != null) {
              state = AttendanceState.completed;
            } else if (todayRecord["clock_in"] != null) {
              state = AttendanceState.working;
            }

            // Sync activity list if empty
            if (activity.isEmpty) {
              if (todayRecord["clock_in"] != null) {
                activity.add({
                  "label": "Clock In",
                  "time": _formatTimeBackend(
                    todayRecord["clock_in"],
                    todayDate,
                  ),
                });
              }
              if (todayRecord["clock_out"] != null) {
                activity.add({
                  "label": "Clock Out",
                  "time": _formatTimeBackend(
                    todayRecord["clock_out"],
                    todayDate,
                  ),
                });
              }
            }
          });
        }
      }
    } catch (e) {
      debugPrint("Failed to sync state: $e");
    }
  }

  String _formatDateBackend(DateTime dt) =>
      "${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}";

  String _formatTimeBackend(String? timeStr, String dateStr) {
    if (timeStr == null || timeStr.isEmpty) return "--:--";
    try {
      // Backend: "HH:mm:ss.SSSSSS", dateStr: "YYYY-MM-DD"
      // Convert to "YYYY-MM-DDTHH:mm:ss.SSSSSSZ" for UTC parsing
      final fullUtc = "${dateStr}T${timeStr}Z";
      final dt = DateTime.parse(fullUtc).toLocal();
      return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    } catch (_) {}
    return timeStr;
  }

  Future<void> _loadPersistedState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final profile = context.read<EmployeeProfileProvider>();
      final empId = profile.employeeId;
      if (empId == null) return;

      final String key = "attendance_state_$empId";
      final String? saved = prefs.getString(key);

      if (saved != null) {
        final Map<String, dynamic> data = jsonDecode(saved);
        setState(() {
          state = AttendanceState.values[data["state"] ?? 0];
          lastCompletedDate = data["lastDate"] != null
              ? DateTime.parse(data["lastDate"])
              : null;
          activity.clear();
          if (data["activity"] != null) {
            activity.addAll(
              List<Map<String, String>>.from(
                (data["activity"] as List).map(
                  (i) => Map<String, String>.from(i),
                ),
              ),
            );
          }
        });
      }
    } catch (e) {
      debugPrint("Failed to load attendance state: $e");
    }
  }

  Future<void> _savePersistedState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final profile = context.read<EmployeeProfileProvider>();
      final empId = profile.employeeId;
      if (empId == null) return;

      final String key = "attendance_state_$empId";
      final data = {
        "state": state.index,
        "lastDate": lastCompletedDate?.toIso8601String(),
        "activity": activity,
      };
      await prefs.setString(key, jsonEncode(data));
    } catch (e) {
      debugPrint("Failed to save attendance state: $e");
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    _btnController.dispose();
    super.dispose();
  }

  Future<bool> _ensureGpsAndPermission() async {
    try {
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
        _showError("Please enable GPS/Location services.");
        await Geolocator.openLocationSettings();
        return false;
      }

      clockInPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium, // Changed to medium for speed
        timeLimit: const Duration(seconds: 10),
      );

      return true;
    } catch (e) {
      _showError("Failed to get location: $e");
      return false;
    }
  }

  String _formatTime(DateTime dt) =>
      "${dt.hour.toString().padLeft(2, '0')}:"
      "${dt.minute.toString().padLeft(2, '0')}:"
      "${dt.second.toString().padLeft(2, '0')}";

  String _formatDate(DateTime dt) => "${dt.day}-${dt.month}-${dt.year}";

  void _addActivity(String label) {
    activity.add({"label": label, "time": _formatTime(now)});
    _savePersistedState();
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
      setState(() => isProcessing = true);

      final profile = context.read<EmployeeProfileProvider>();
      final attendance = context.read<AttendanceProvider>();

      try {
        final pos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 10),
        );

        final success = await attendance.markAttendance(
          empId: profile.employeeId ?? 0,
          action: "check_out",
          lat: pos.latitude,
          lng: pos.longitude,
          token: profile.token,
        );

        if (success) {
          setState(() {
            state = AttendanceState.completed;
            lastCompletedDate = now;
            _addActivity("Clock Out");
          });

          // Success Popup
          if (mounted) {
            SuccessPopup.show(context, "Clock out successful");
          }
        } else {
          _showError(
            attendance.errorMessage ?? "Failed to clock out on server.",
          );
        }
      } catch (e) {
        _showError("Error during clock out: $e");
      } finally {
        setState(() => isProcessing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color breakColor = Color(0xFFF9A825);

    final profile = context.watch<EmployeeProfileProvider>();
    final String userName = profile.name;

    final bool alreadyCompletedToday =
        state == AttendanceState.completed &&
        lastCompletedDate != null &&
        lastCompletedDate!.year == now.year &&
        lastCompletedDate!.month == now.month &&
        lastCompletedDate!.day == now.day;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),

            /// 🔹 WELCOME CARD
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F4C5C), Color(0xFF3CA6A6)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Welcome back 👋",
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        Text(
                          userName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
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
                          fontSize: 12,
                          color: Colors.white70,
                        ),
                      ),
                      Text(
                        _formatTime(now),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "Local",
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 🔥 ANIMATED 3D CLOCK BUTTON
            GestureDetector(
              onTapDown: (_) => _btnController.reverse(),
              onTapUp: (_) => _btnController.forward(),
              onTapCancel: () => _btnController.forward(),
              onTap: (alreadyCompletedToday || isProcessing)
                  ? null
                  : () async {
                      final attendance = context.read<AttendanceProvider>();

                      if (state == AttendanceState.notStarted) {
                        setState(() => isProcessing = true);

                        try {
                          final ok = await _ensureGpsAndPermission();
                          if (!ok) {
                            setState(() => isProcessing = false);
                            return;
                          }

                          final success = await attendance.markAttendance(
                            empId: profile.employeeId ?? 0,
                            action: "check_in",
                            lat: clockInPosition?.latitude ?? 0.0,
                            lng: clockInPosition?.longitude ?? 0.0,
                            token: profile.token,
                          );

                          if (success) {
                            setState(() {
                              state = AttendanceState.working;
                              _addActivity("Clock In");
                            });
                            _savePersistedState();

                            // Success Popup
                            if (mounted) {
                              SuccessPopup.show(context, "Clock in successful");
                            }
                          } else {
                            _showError(
                              attendance.errorMessage ??
                                  "Failed to clock in on server.",
                            );
                          }
                        } catch (e) {
                          _showError("Error during clock in: $e");
                        } finally {
                          if (mounted) setState(() => isProcessing = false);
                        }
                      } else if (state == AttendanceState.working) {
                        await _confirmClockOut();
                      } else if (state == AttendanceState.breakTime) {
                        setState(() => isProcessing = true);
                        try {
                          final success = await attendance.markAttendance(
                            empId: profile.employeeId ?? 0,
                            action:
                                "check_in", // Possibly resume is also check_in?
                            lat: 0.0,
                            lng: 0.0,
                            token: profile.token,
                          );
                          if (success) {
                            setState(() {
                              state = AttendanceState.working;
                              _addActivity("Break End");
                            });
                            _savePersistedState();
                          } else {
                            _showError(
                              attendance.errorMessage ??
                                  "Failed to resume on server.",
                            );
                          }
                        } catch (e) {
                          _showError("Error during resume: $e");
                        } finally {
                          if (mounted) setState(() => isProcessing = false);
                        }
                      }
                    },
              child: ScaleTransition(
                scale: _scaleAnim,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _buttonColor(),
                    boxShadow: [
                      BoxShadow(
                        color: _buttonColor().withValues(alpha: 0.6),
                        blurRadius: 24,
                        offset: const Offset(0, 16),
                      ),
                      const BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(0, 4),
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
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _buttonSubText(),
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// 🔹 BREAK BUTTON
            if (state == AttendanceState.working)
              GestureDetector(
                onTap: () async {
                  setState(() => isProcessing = true);
                  final profile = context.read<EmployeeProfileProvider>();
                  final attendance = context.read<AttendanceProvider>();

                  try {
                    final success = await attendance.markAttendance(
                      empId: profile.employeeId ?? 0,
                      action: "check_out",
                      lat: 0.0,
                      lng: 0.0,
                      token: profile.token,
                    );

                    if (success) {
                      setState(() {
                        state = AttendanceState.breakTime;
                        _addActivity("Break Start");
                      });
                      _savePersistedState();
                    } else {
                      _showError(
                        attendance.errorMessage ??
                            "Failed to start break on server.",
                      );
                    }
                  } catch (e) {
                    _showError("Error starting break: $e");
                  } finally {
                    if (mounted) setState(() => isProcessing = false);
                  }
                },
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: breakColor,
                    boxShadow: [
                      BoxShadow(
                        color: breakColor.withValues(alpha: 0.4),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.coffee, color: Colors.white, size: 22),
                        const SizedBox(height: 3),
                        Text(
                          "BREAK",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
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
            Consumer<AttendanceProvider>(
              builder: (context, attendance, _) {
                if (attendance.errorMessage != null && activity.isEmpty) {
                  return Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: Colors.red,
                          size: 24,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          attendance.errorMessage!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.red.shade900,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (activity.isEmpty) return const SizedBox.shrink();

                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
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
                      const SizedBox(height: 6),
                      ...activity.map(
                        (e) => ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.access_time,
                            color: Colors.teal,
                            size: 20,
                          ),
                          title: Text(
                            e["label"]!,
                            style: const TextStyle(fontSize: 14),
                          ),
                          trailing: Text(
                            e["time"]!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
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
