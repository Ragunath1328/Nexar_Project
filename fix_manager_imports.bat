@echo off
setlocal enabledelayedexpansion

echo Fixing manager presentation imports...

for /r "lib\features\manager\presentation" %%f in (*.dart) do (
    powershell -Command "(Get-Content '%%f' -Raw) -replace \"import '../../../widgets/side_drawer_manager.dart';\", \"import '../widgets/side_drawer_manager.dart';\" | Set-Content '%%f'"
)

echo Done!
