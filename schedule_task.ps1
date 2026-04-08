# HARO Tool — Windows Task Scheduler Setup
# Run this script once as Administrator to create scheduled tasks.
# Right-click this file → "Run with PowerShell"

$ScriptPath = "C:\Users\erics\OneDrive\Desktop\HARO Tool\haro_tool.py"
$PythonPath = (Get-Command python).Source

if (-not $PythonPath) {
    Write-Error "Python not found in PATH. Install Python and try again."
    exit 1
}

Write-Host "Setting up HARO Tool scheduled tasks..."
Write-Host "  Python: $PythonPath"
Write-Host "  Script: $ScriptPath"

# HARO sends emails ~5:35 AM, ~12:35 PM, ~5:35 PM Eastern
$triggers = @(
    (New-ScheduledTaskTrigger -Daily -At "5:45AM"),
    (New-ScheduledTaskTrigger -Daily -At "12:45PM"),
    (New-ScheduledTaskTrigger -Daily -At "5:45PM")
)

$action = New-ScheduledTaskAction `
    -Execute $PythonPath `
    -Argument "`"$ScriptPath`"" `
    -WorkingDirectory "C:\Users\erics\OneDrive\Desktop\HARO Tool"

$settings = New-ScheduledTaskSettingsSet `
    -ExecutionTimeLimit (New-TimeSpan -Minutes 10) `
    -StartWhenAvailable `
    -RunOnlyIfNetworkAvailable

# Remove existing task if it exists
Unregister-ScheduledTask -TaskName "HARO Tool" -Confirm:$false -ErrorAction SilentlyContinue

# Register new task
Register-ScheduledTask `
    -TaskName "HARO Tool" `
    -Description "Analyzes HARO emails and posts PR opportunities to Slack" `
    -Trigger $triggers `
    -Action $action `
    -Settings $settings `
    -RunLevel Highest

Write-Host ""
Write-Host "Done! Scheduled tasks created:"
Write-Host "  - 5:45 AM daily"
Write-Host "  - 12:45 PM daily"
Write-Host "  - 5:45 PM daily"
Write-Host ""
Write-Host "To verify: open Task Scheduler and look for 'HARO Tool'"
Write-Host "To run manually right now: python `"$ScriptPath`""
