Step 1: Create a Folder for Logs
->Open File Explorer and create the following folder:C:\C#\Task_Scheduler\Logs
->This folder will store all execution logs.
Step 2: Create a Batch File
Open Notepad and paste the following code:

@echo off
set LOGDIR=C:\C#\Task_Scheduler\Logs
if not exist "%LOGDIR%" mkdir "%LOGDIR%"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set TS=%%i
set LOGFILE=%LOGDIR%\TaskScheduler_%TS%.log
echo ================================================== > "%LOGFILE%"
echo Started: %DATE% %TIME% >> "%LOGFILE%"
echo ================================================== >> "%LOGFILE%"
"C:\C#\Task_Scheduler\Task-Scheduler.exe" >> "%LOGFILE%" 2>&1
echo. >> "%LOGFILE%"
echo Finished: %DATE% %TIME% >> "%LOGFILE%"

Save the file as:
C:\C#\Task_Scheduler\Run_TaskScheduler.bat

Important:
Ensure the extension is .bat, not .txt.

Step 3: Test the Batch File
Navigate to:
C:\C#\Task_Scheduler
Double-click:
Run_TaskScheduler.bat
Verify that:
The EXE runs successfully.
A log file is created in:
C:\C#\Task_Scheduler\Logs
Example:
TaskScheduler_20260614_204501.log
Open the log file and confirm the output is present.

Step 4: Open Task Scheduler
Press Windows + R
Type:
taskschd.msc
Click OK
The Task Scheduler window opens.

Step 5: Create a New Task
Click:
Task Scheduler Library
Then select:
Create Task...
Use Create Task, not Create Basic Task.

Step 6: Configure the General Tab
Fill in:
Name
TaskSchedulerConsoleApp
Description
Run Task-Scheduler.exe every 5 minutes and save output to log files.
Check:
✓ Run whether user is logged on or not
✓ Run with highest privileges

Step 7: Configure the Trigger
Select the Triggers tab.
Click:
New...
Configure:
Begin the task
On a schedule
Settings
Daily
Start
Choose current date and time.
Enable:
Repeat task every: 5 minutes
For a duration of: Indefinitely
Ensure:
✓ Enabled
Click OK.

Step 8: Configure the Action
Go to the Actions tab.
Click:
New...
Configure:
Action
Start a program
Program/script
C:\C#\Task_Scheduler\Run_TaskScheduler.bat
Leave other fields blank.
Click OK.

Step 9: Configure Conditions
Open the Conditions tab.
Uncheck if present:
Start the task only if the computer is on AC power
This allows execution even when on battery power.

Step 10: Configure Settings
Open the Settings tab.
Check:
✓ Allow task to be run on demand
✓ Run task as soon as possible after a scheduled start is missed
✓ If the task fails, restart every: 1 minute
Optionally:
Attempt to restart up to: 3 times

Step 11: Save the Task
Click:
OK
If prompted, enter your Windows username and password.

Step 12: Test the Scheduled Task

In Task Scheduler:

Select your task.
Right-click.
Click:
Run

Wait a few seconds.

Check:

C:\C#\Task_Scheduler\Logs

A new log file should appear.

Step 13: Verify Task Execution

In Task Scheduler:

Select your task and check:

Last Run Time
Last Run Result

Expected result:

0x0

0x0 means the task completed successfully.

Expected Folder Structure
C:\
 └─ C#
     └─ Task_Scheduler
         │
         ├─ Task-Scheduler.exe
         ├─ Run_TaskScheduler.bat
         │
         └─ Logs
              ├─ TaskScheduler_20260614_204501.log
              ├─ TaskScheduler_20260614_205001.log
              └─ TaskScheduler_20260614_205501.log
Useful Troubleshooting

If the task runs manually but not from Task Scheduler:

Check History tab of the task.
Verify the EXE path is correct.
Verify the account running the task has access to:
C:\C#\Task_Scheduler
C:\C#\Task_Scheduler\Logs
Test the BAT file manually from Command Prompt:
C:\C#\Task_Scheduler\Run_TaskScheduler.bat
Check the generated log file for any errors captured via:
2>&1

This will help identify issues with the EXE itself.