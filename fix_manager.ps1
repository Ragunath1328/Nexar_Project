$files = Get-ChildItem -Path "lib\features\manager\presentation" -Recurse -Filter "*.dart"
foreach ($file in $files) {
    $content = Get-Content $file.FullName
    $content = $content -replace "import '\.\./\.\./\.\./widgets/side_drawer_manager\.dart';", "import '../widgets/side_drawer_manager.dart';"
    Set-Content -Path $file.FullName -Value $content
}
Write-Host "Done"
