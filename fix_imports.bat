@echo off
echo Fixing imports in presentation layer files...

REM Fix manager widget imports
powershell -Command "(Get-Content 'lib\features\manager\presentation\**\*.dart' -Raw) -replace \"import '../../../widgets/side_drawer_manager.dart';\", \"import '../widgets/side_drawer_manager.dart';\" | Set-Content 'lib\features\manager\presentation\**\*.dart'"

REM Fix employee widget imports  
powershell -Command "(Get-Content 'lib\features\employee\presentation\**\*.dart' -Raw) -replace \"import '../../../widgets/side_drawer_employee.dart';\", \"import '../widgets/side_drawer_employee.dart';\" | Set-Content 'lib\features\employee\presentation\**\*.dart'"

REM Fix employee provider imports
powershell -Command "(Get-Content 'lib\features\employee\presentation\**\*.dart' -Raw) -replace \"import '../../../providers/\", \"import '../../logic/\" | Set-Content 'lib\features\employee\presentation\**\*.dart'"

REM Fix core widget imports
powershell -Command "(Get-Content 'lib\features\employee\presentation\**\*.dart' -Raw) -replace \"import '../../../widgets/back_button_global.dart';\", \"import '../../../../core/widgets/back_button_global.dart';\" | Set-Content 'lib\features\employee\presentation\**\*.dart'"

echo Import fixes complete!
