@echo off
rem Prideda LitAltGrNect prie lietuviu kalbos klaviaturu (dabartiniam vartotojui).
rem Jei lietuviu kalbos sarase nera, ji pridedama.
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$l = Get-WinUserLanguageList; $lt = $l | Where-Object { $_.LanguageTag -like 'lt*' } | Select-Object -First 1;" ^
  "if (-not $lt) { $l.Add('lt-LT'); $lt = $l | Where-Object { $_.LanguageTag -like 'lt*' } | Select-Object -First 1 };" ^
  "if ($lt.InputMethodTips -notcontains '0427:A0270427') { $lt.InputMethodTips.Add('0427:A0270427') };" ^
  "Set-WinUserLanguageList $l -Force; Write-Host 'LitAltGrNect ijungtas. Perjungimas: Win + Tarpas.'"
pause
