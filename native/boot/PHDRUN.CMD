@echo off
setlocal
set RESULTS=
for %%P in (C D E F G H I J K L) do if exist %%P:\PHDO.TAG set RESULTS=%%P:
if not defined RESULTS (
    echo Results disk not found
    exit /b 2
)
ver > %RESULTS%\host.txt
echo systemroot=%SYSTEMROOT% >> %RESULTS%\host.txt
echo architecture=%PROCESSOR_ARCHITECTURE% >> %RESULTS%\host.txt
reg query "HKLM\Software\Microsoft\Windows NT\CurrentVersion" /v BuildLabEx >> %RESULTS%\host.txt 2>&1
dir "%SYSTEMROOT%\system32\vbscript.dll" >> %RESULTS%\host.txt 2>&1
dir "%SYSTEMROOT%\system32\cscript.exe" >> %RESULTS%\host.txt 2>&1
if not exist "%SYSTEMROOT%\system32\cscript.exe" (
    echo No cscript > %RESULTS%\status.txt
    exit /b 3
)
if not exist "%SYSTEMROOT%\system32\vbscript.dll" (
    echo No vbscript > %RESULTS%\status.txt
    exit /b 4
)
for %%V in ("%~dp0neutral-*.vbs" "%~dp0typed-*.vbs" "%~dp0phase.vbs" "%~dp0consumers.vbs" "%~dp0twostep.vbs" "%~dp0timer.vbs" "%~dp0intermediate.vbs" "%~dp0figure.vbs" "%~dp0controls.vbs") do (
  "%SYSTEMROOT%\system32\cscript.exe" //nologo //T:45 "%%~fV" > "%RESULTS%\%%~nV.txt" 2> "%RESULTS%\%%~nV.err"
  if errorlevel 1 echo %%~nV failed >> "%RESULTS%\status.txt"
)
echo Done >> "%RESULTS%\status.txt"
echo Observations saved on %RESULTS%
