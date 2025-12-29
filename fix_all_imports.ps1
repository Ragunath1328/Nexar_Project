# PowerShell script to fix all imports in presentation layer

Write-Host "Fixing imports in employee presentation files..." -ForegroundColor Green

# Get all dart files in employee presentation
$employeeFiles = Get-ChildItem -Path "lib\features\employee\presentation" -Filter "*.dart" -Recurse

foreach ($file in $employeeFiles) {
    $content = Get-Content $file.FullName -Raw
    
    # Fix provider imports
    $content = $content -replace "import '../../../providers/employee_profile_provider.dart';", "import '../../logic/employee_profile_provider.dart';"
    $content = $content -replace "import '../../../providers/attendance_provider.dart';", "import '../../logic/attendance_provider.dart';"
    $content = $content -replace "import '../../../providers/auth_provider.dart';", "import '../../../auth/logic/auth_provider.dart';"
    $content = $content -replace "import '../../../providers/employee_team_provider.dart';", "import '../../logic/employee_team_provider.dart';"
    
    # Fix widget imports
    $content = $content -replace "import '../../../widgets/side_drawer_employee.dart';", "import '../widgets/side_drawer_employee.dart';"
    $content = $content -replace "import '../../../widgets/back_button_global.dart';", "import '../../../../core/widgets/back_button_global.dart';"
    
    Set-Content -Path $file.FullName -Value $content
}

Write-Host "Fixing imports in manager presentation files..." -ForegroundColor Green

# Get all dart files in manager presentation
$managerFiles = Get-ChildItem -Path "lib\features\manager\presentation" -Filter "*.dart" -Recurse

foreach ($file in $managerFiles) {
    $content = Get-Content $file.FullName -Raw
    
    # Fix widget imports
    $content = $content -replace "import '../../../widgets/side_drawer_manager.dart';", "import '../widgets/side_drawer_manager.dart';"
    
    Set-Content -Path $file.FullName -Value $content
}

Write-Host "All imports fixed successfully!" -ForegroundColor Cyan
