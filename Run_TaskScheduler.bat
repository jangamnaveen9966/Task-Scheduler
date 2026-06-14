@echo off

set LOGDIR=C:\C#\Task_Scheduler\Logs

if not exist "%LOGDIR%" mkdir "%LOGDIR%"

for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set TS=%%i

set LOGFILE=%LOGDIR%\TaskScheduler_%TS%.log

echo Started: %DATE% %TIME% > "%LOGFILE%"

"C:\C#\Task_Scheduler\Task-Scheduler.exe" >> "%LOGFILE%" 2>&1

echo Finished: %DATE% %TIME% >> "%LOGFILE%"