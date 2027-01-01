::@echo off
cd /d "%~dp0"

git clean -fdxq -e hemtt.exe && git reset --hard


::RD /S /Q "P:\A3A"
::ROBOCOPY ".\A3A" "P:\A3A"

::cd ".\Tools\ArmaScriptCompiler"
::ArmaScriptCompiler.exe
::cd ..\..

::cd ".\Tools\Builder"
::powershell -file "buildAddons.ps1"
::cd ..\..

::pwsh -file ".\Tools\hemtt-check.ps1" -hemtt ".\Tools\hemtt.exe"

cd .\A3A
set hemtt="..\Tools\hemtt.exe"
%hemtt% check
%hemtt% build
cd ..

pause
