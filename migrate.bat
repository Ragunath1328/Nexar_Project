@echo off
echo Creating Employee presentation directories...
if not exist "lib\features\employee\presentation\dashboard" mkdir "lib\features\employee\presentation\dashboard"
if not exist "lib\features\employee\presentation\attendance" mkdir "lib\features\employee\presentation\attendance"
if not exist "lib\features\employee\presentation\profile" mkdir "lib\features\employee\presentation\profile"
if not exist "lib\features\employee\presentation\my_team" mkdir "lib\features\employee\presentation\my_team"
if not exist "lib\features\employee\presentation\leave" mkdir "lib\features\employee\presentation\leave"
if not exist "lib\features\employee\presentation\documents" mkdir "lib\features\employee\presentation\documents"
if not exist "lib\features\employee\presentation\widgets" mkdir "lib\features\employee\presentation\widgets"

echo Creating Manager presentation directories...
if not exist "lib\features\manager\presentation\dashboard" mkdir "lib\features\manager\presentation\dashboard"
if not exist "lib\features\manager\presentation\employees" mkdir "lib\features\manager\presentation\employees"
if not exist "lib\features\manager\presentation\attendance" mkdir "lib\features\manager\presentation\attendance"
if not exist "lib\features\manager\presentation\payroll" mkdir "lib\features\manager\presentation\payroll"
if not exist "lib\features\manager\presentation\masters" mkdir "lib\features\manager\presentation\masters"
if not exist "lib\features\manager\presentation\reports" mkdir "lib\features\manager\presentation\reports"
if not exist "lib\features\manager\presentation\hr_manager" mkdir "lib\features\manager\presentation\hr_manager"
if not exist "lib\features\manager\presentation\widgets" mkdir "lib\features\manager\presentation\widgets"

echo Copying Employee screens...
copy /Y "lib\screens\employee\dashboard\*.dart" "lib\features\employee\presentation\dashboard\" >nul 2>&1
copy /Y "lib\screens\employee\attendance\*.dart" "lib\features\employee\presentation\attendance\" >nul 2>&1
copy /Y "lib\screens\employee\profile\*.dart" "lib\features\employee\presentation\profile\" >nul 2>&1
copy /Y "lib\screens\employee\my_team\*.dart" "lib\features\employee\presentation\my_team\" >nul 2>&1
copy /Y "lib\screens\employee\leave\*.dart" "lib\features\employee\presentation\leave\" >nul 2>&1
copy /Y "lib\screens\employee\documents\*.dart" "lib\features\employee\presentation\documents\" >nul 2>&1

echo Copying Manager screens...
copy /Y "lib\screens\manager\dashboard\*.dart" "lib\features\manager\presentation\dashboard\" >nul 2>&1
copy /Y "lib\screens\manager\employees\*.dart" "lib\features\manager\presentation\employees\" >nul 2>&1
copy /Y "lib\screens\manager\attendance\*.dart" "lib\features\manager\presentation\attendance\" >nul 2>&1
copy /Y "lib\screens\manager\payroll\*.dart" "lib\features\manager\presentation\payroll\" >nul 2>&1
copy /Y "lib\screens\manager\masters\*.dart" "lib\features\manager\presentation\masters\" >nul 2>&1
copy /Y "lib\screens\manager\reports\*.dart" "lib\features\manager\presentation\reports\" >nul 2>&1
copy /Y "lib\screens\manager\hr_manager\*.dart" "lib\features\manager\presentation\hr_manager\" >nul 2>&1

echo Copying widgets...
copy /Y "lib\widgets\side_drawer_employee.dart" "lib\features\employee\presentation\widgets\" >nul 2>&1
copy /Y "lib\widgets\side_drawer_manager.dart" "lib\features\manager\presentation\widgets\" >nul 2>&1

echo Migration complete!
