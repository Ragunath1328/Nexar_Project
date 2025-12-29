import 'package:flutter/material.dart';

// LOGIN
import '../features/auth/presentation/login_page.dart';

// MANAGER
import '../features/manager/presentation/dashboard/manager_dashboard_page.dart';
import '../features/manager/presentation/employees/all_employees_page.dart';
import '../features/manager/presentation/employees/add_employee_page.dart';
import '../features/manager/presentation/employees/employee_bulk_upload_page.dart';
import '../features/manager/presentation/attendance/attendance_page.dart';
import '../features/manager/presentation/payroll/payroll_list_page.dart';
import '../features/manager/presentation/payroll/generate_payroll_page.dart';
import '../features/manager/presentation/payroll/payroll_config_page.dart';
import '../features/manager/presentation/masters/companies_page.dart';
import '../features/manager/presentation/masters/departments_page.dart';
import '../features/manager/presentation/masters/roles_page.dart';
import '../features/manager/presentation/masters/tenants_page.dart';
import '../features/manager/presentation/masters/work_schedules_page.dart';
import '../features/manager/presentation/masters/working_hours_page.dart';
import '../features/manager/presentation/reports/reports_page.dart';
import '../features/manager/presentation/reports/employee_history_page.dart';
import '../features/manager/presentation/reports/report_attendance_page.dart';
import '../features/manager/presentation/reports/report_payroll_configuration_page.dart';
import '../features/manager/presentation/hr_manager/manager_profile_page.dart';

// EMPLOYEE (NO DUPLICATE IMPORTS)
import '../features/employee/presentation/dashboard/employee_dashboard_page.dart';
import '../features/employee/presentation/my_team/employee_my_team_page.dart';
import '../features/employee/presentation/documents/employee_documents_page.dart';
import '../features/employee/presentation/attendance/employee_mark_attendance_page.dart';
import '../features/employee/presentation/attendance/employee_view_records_page.dart';
import '../features/employee/presentation/attendance/employee_mark_ot_attendance_page.dart';
import '../features/employee/presentation/leave/employee_request_leave_page.dart';
import '../features/employee/presentation/leave/view_leave_requests_page.dart';
import '../features/employee/presentation/profile/employee_profile_page.dart';
class AppRoutes {
  // LOGIN

  static const String login = "/";

  // MANAGER
  static const String managerDashboard = '/manager/dashboard';
  static const String allEmployees = '/manager/employees/all';
  static const String addEmployee = '/manager/employees/add';
  static const String bulkUpload = '/manager/employees/bulkUpload';
  static const String attendance = '/manager/attendance';
  static const String payrollList = '/manager/payroll/list';
  static const String generatePayroll = '/manager/payroll/generate';
  static const String payrollConfig = '/manager/payroll/config';
  static const String companies = '/manager/masters/companies';
  static const String departments = '/manager/masters/departments';
  static const String roles = '/manager/masters/roles';
  static const String tenants = '/manager/masters/tenants';
  static const String workSchedules = '/manager/masters/workSchedules';
  static const String workingHours = '/manager/masters/workingHours';
  static const String reports = '/manager/reports';
  static const String employeeHistory = '/manager/reports/employeeHistory';
  static const String attendanceReport = '/manager/reports/attendance';
  static const String payrollConfigReport = '/manager/reports/payrollConfig';
  static const String managerProfile = '/manager/profile';

  // EMPLOYEE
  static const String employeeDashboard = '/employee/dashboard';
  static const String employeeMyTeam = '/employee/myTeam';
  static const String employeeDocuments = '/employee/documents';
  static const String markAttendance = '/employee/attendance/mark';
  static const String attendanceRecords = '/employee/attendance/records';
  static const String markOTAttendance = '/employee/attendance/ot';
  static const String requestLeave = '/employee/leave/request';
  static const String viewLeaveRequests = '/employee/leave/view';
  static const String myProfile = '/employee/profile';

  static final Map<String, WidgetBuilder> routes = {
    login: (_) => const LoginPage(),

    // Manager
    managerDashboard: (_) => const ManagerDashboardPage(),
    allEmployees: (_) => const AllEmployeesPage(),
    addEmployee: (_) => const AddEmployeePage(),
    bulkUpload: (_) => const EmployeeBulkUploadPage(),
    attendance: (_) => const AttendancePage(),
    payrollList: (_) => const PayrollListPage(),
    generatePayroll: (_) => const GeneratePayrollPage(),
    payrollConfig: (_) => const PayrollConfigPage(),
    companies: (_) => const CompaniesPage(),
    departments: (_) => const DepartmentsPage(),
    roles: (_) => const RolesPage(),
    tenants: (_) => const TenantsPage(),
    workSchedules: (_) => const WorkSchedulesPage(),
    workingHours: (_) => const WorkingHoursPage(),
    reports: (_) => const ReportsPage(),
    employeeHistory: (_) => const EmployeeHistoryPage(),
    attendanceReport: (_) => const ReportAttendancePage(),
    payrollConfigReport: (_) => const ReportPayrollConfigurationPage(),
    managerProfile: (_) => const ManagerProfilePage(),

    // Employee
    employeeDashboard: (_) => const EmployeeDashboardPage(),
    employeeMyTeam: (_) => const EmployeeMyTeamPage(),
    employeeDocuments: (_) => const EmployeeDocumentsPage(),
    markAttendance: (_) => EmployeeMarkAttendancePage(),
    attendanceRecords: (_) => const EmployeeViewRecordsPage(),
    markOTAttendance: (_) => const EmployeeMarkOTPage(),
    requestLeave: (_) => const RequestLeavePage(),
    viewLeaveRequests: (_) => const ViewLeaveRequestsPage(),
    myProfile: (_) => const EmployeeProfilePage(),

  };
}
