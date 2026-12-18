@echo off
setlocal DisableDelayedExpansion
set "CASEBOOK41_UNINSTALL_DIR=%~dp0"

powershell.exe -NoProfile -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "try {" ^
  "    $mod = Get-Item -LiteralPath $env:CASEBOOK41_UNINSTALL_DIR;" ^
  "    $plugins = $mod.Parent;" ^
  "    if ($mod.Name -ne 'Casebook41' -or $null -eq $plugins -or $plugins.Name -ne 'plugins' -or $null -eq $plugins.Parent -or $plugins.Parent.Name -ne 'BepInEx') {" ^
  "        throw 'Run this file from the installed BepInEx/plugins/Casebook41 folder.';" ^
  "    }" ^
  "    $loader = $plugins.Parent;" ^
  "    if ($null -eq $loader.Parent -or -not (Test-Path -LiteralPath (Join-Path $loader.Parent.FullName 'disco.exe') -PathType Leaf)) {" ^
  "        throw 'disco.exe was not found beside BepInEx. Check the installation folder.';" ^
  "    }" ^
  "    $dll = Join-Path $mod.FullName 'Casebook41.dll';" ^
  "    if (-not (Test-Path -LiteralPath $dll)) { Write-Host 'Casebook 41 is already uninstalled here.'; exit 0 }" ^
  "    if (Get-Process -Name disco -ErrorAction SilentlyContinue) { throw 'Close Disco Elysium completely, then run this again.' }" ^
  "    $file = Get-Item -LiteralPath $dll -Force;" ^
  "    if ($file.PSIsContainer -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) {" ^
  "        throw 'The plug-in path is not a regular file.';" ^
  "    }" ^
  "    Remove-Item -LiteralPath $file.FullName;" ^
  "    if (Test-Path -LiteralPath $dll) { throw 'The plug-in could not be removed.' }" ^
  "    Write-Host 'Casebook 41 uninstalled. Saves, settings, BepInEx, and other mods were kept.';" ^
  "    exit 0;" ^
  "} catch { Write-Host $_.Exception.Message; exit 1 }"

set "UNINSTALL_EXIT_CODE=%ERRORLEVEL%"
if not defined CASEBOOK41_SKIP_PAUSE pause
exit /b %UNINSTALL_EXIT_CODE%
