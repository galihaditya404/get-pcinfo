@echo off
for /f "delims=[] tokens=2" %%a in ('ping -4 -n 1 %ComputerName% ^| findstr [') do set NetworkIP=%%a
FOR /F "tokens=16" %%A IN ('"ipconfig /all | findstr Host"') DO SET Host=%%A
echo +--------------------------------------------------------+
echo.+ PC Info Edit By Edwin                                  +
echo +--------------------------------------------------------+
echo + IP address ................ : %NetworkIP%
echo + Computer name ............. : %Host%
echo + Operating System is ....... : Windows %OSName% %OSArch%
echo + User Logon is ............. : %userprofile%
echo +--------------------------------------------------------+
REG QUERY "HKLM\SYSTEM\CurrentControlSet\services\LanmanServer\Parameters" /v "srvcomment" | Find "REG_SZ"
echo +--------------------------------------------------------+
pause