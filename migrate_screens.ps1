# PowerShell script to create directories and copy presentation screens

Write-Host "Creating directory structure..." -ForegroundColor Green

# Create Employee presentation directories
New-Item -ItemType Directory -Force -Path "lib\features\employee\presentation\dashboard" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\employee\presentation\attendance" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\employee\presentation\profile" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\employee\presentation\my_team" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\employee\presentation\leave" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\employee\presentation\documents" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\employee\presentation\widgets" | Out-Null

# Create Manager presentation directories
New-Item -ItemType Directory -Force -Path "lib\features\manager\presentation\dashboard" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\manager\presentation\employees" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\manager\presentation\attendance" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\manager\presentation\payroll" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\manager\presentation\masters" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\manager\presentation\reports" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\manager\presentation\hr_manager" | Out-Null
New-Item -ItemType Directory -Force -Path "lib\features\manager\presentation\widgets" | Out-Null

Write-Host "Copying Employee screens..." -ForegroundColor Green

# Copy Employee screens
Copy-Item "lib\screens\employee\dashboard\*.dart" "lib\features\employee\presentation\dashboard\" -Force
Copy-Item "lib\screens\employee\attendance\*.dart" "lib\features\employee\presentation\attendance\" -Force
Copy-Item "lib\screens\employee\profile\*.dart" "lib\features\employee\presentation\profile\" -Force
Copy-Item "lib\screens\employee\my_team\*.dart" "lib\features\employee\presentation\my_team\" -Force
Copy-Item "lib\screens\employee\leave\*.dart" "lib\features\employee\presentation\leave\" -Force
Copy-Item "lib\screens\employee\documents\*.dart" "lib\features\employee\presentation\documents\" -Force

Write-Host "Copying Manager screens..." -ForegroundColor Green

# Copy Manager screens
Copy-Item "lib\screens\manager\dashboard\*.dart" "lib\features\manager\presentation\dashboard\" -Force
Copy-Item "lib\screens\manager\employees\*.dart" "lib\features\manager\presentation\employees\" -Force
Copy-Item "lib\screens\manager\attendance\*.dart" "lib\features\manager\presentation\attendance\" -Force
Copy-Item "lib\screens\manager\payroll\*.dart" "lib\features\manager\presentation\payroll\" -Force
Copy-Item "lib\screens\manager\masters\*.dart" "lib\features\manager\presentation\masters\" -Force
Copy-Item "lib\screens\manager\reports\*.dart" "lib\features\manager\presentation\reports\" -Force
Copy-Item "lib\screens\manager\hr_manager\*.dart" "lib\features\manager\presentation\hr_manager\" -Force

Write-Host "Copying widgets..." -ForegroundColor Green

# Copy widgets
Copy-Item "lib\widgets\side_drawer_employee.dart" "lib\features\employee\presentation\widgets\" -Force
Copy-Item "lib\widgets\side_drawer_manager.dart" "lib\features\manager\presentation\widgets\" -Force

Write-Host "All files copied successfully!" -ForegroundColor Cyan
