import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/employee/logic/employee_team_provider.dart';
import 'features/auth/logic/auth_provider.dart';
import 'features/employee/logic/employee_dashboard_provider.dart';
import 'features/employee/logic/employee_profile_provider.dart';
import 'features/manager/logic/profile_provider.dart';
import 'features/employee/logic/attendance_provider.dart';

import 'routes/app_routes.dart';

void main() {
  runApp(const NexarApp());
}

class NexarApp extends StatelessWidget {
  const NexarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => EmployeeTeamProvider()),

        // 🔥 Manager
        ChangeNotifierProvider(create: (_) => ProfileProvider()),

        // 🔥 Employee
        ChangeNotifierProvider(create: (_) => EmployeeDashboardProvider()),
        ChangeNotifierProvider(create: (_) => EmployeeProfileProvider()),

        // 🔥 Attendance
        ChangeNotifierProvider(create: (_) => AttendanceProvider()),
      ],
      child: Builder(
        builder: (context) {
          return MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(boldText: false, textScaler: TextScaler.linear(1.0)),
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              title: "Nexar HRMS",

              // 🔥 ROOT FIX — MATERIAL 2 (STABLE)
              theme: ThemeData(
                primarySwatch: Colors.teal,
                useMaterial3: false, // ✅ IMPORTANT FIX
                fontFamily: 'Roboto',

                // Global icon size
                iconTheme: const IconThemeData(size: 20),

                // Compact text
                textTheme: const TextTheme(
                  bodyMedium: TextStyle(fontSize: 12),
                  bodySmall: TextStyle(fontSize: 11),
                  titleMedium: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  titleLarge: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  headlineSmall: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // Buttons
                elevatedButtonTheme: ElevatedButtonThemeData(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Input fields
                inputDecorationTheme: InputDecorationTheme(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 12,
                  ),
                  labelStyle: const TextStyle(fontSize: 12),
                  hintStyle: const TextStyle(fontSize: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),

              initialRoute: AppRoutes.login,
              routes: AppRoutes.routes,
            ),
          );
        },
      ),
    );
  }
}
