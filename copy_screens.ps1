# PowerShell script to copy presentation screens to new feature structure

Write-Host "Copying Employee Presentation Screens..." -ForegroundColor Green

# Employee screens
Copy-Item "lib\screens\employee\dashboard\*" "lib\features\employee\presentation\dashboard\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\employee\attendance\*" "lib\features\employee\presentation\attendance\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\employee\profile\*" "lib\features\employee\presentation\profile\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\employee\my_team\*" "lib\features\employee\presentation\my_team\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\employee\leave\*" "lib\features\employee\presentation\leave\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\employee\documents\*" "lib\features\employee\presentation\documents\" -Force -ErrorAction SilentlyContinue

Write-Host "Copying Manager Presentation Screens..." -ForegroundColor Green

# Manager screens
Copy-Item "lib\screens\manager\dashboard\*" "lib\features\manager\presentation\dashboard\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\manager\employees\*" "lib\features\manager\presentation\employees\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\manager\attendance\*" "lib\features\manager\presentation\attendance\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\manager\payroll\*" "lib\features\manager\presentation\payroll\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\manager\masters\*" "lib\features\manager\presentation\masters\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\manager\reports\*" "lib\features\manager\presentation\reports\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\screens\manager\hr_manager\*" "lib\features\manager\presentation\hr_manager\" -Force -ErrorAction SilentlyContinue

Write-Host "Copying Widget Files..." -ForegroundColor Green

# Widgets
Copy-Item "lib\widgets\side_drawer_employee.dart" "lib\features\employee\presentation\widgets\" -Force -ErrorAction SilentlyContinue
Copy-Item "lib\widgets\side_drawer_manager.dart" "lib\features\manager\presentation\widgets\" -Force -ErrorAction SilentlyContinue

Write-Host "Copy completed!" -ForegroundColor Cyan
