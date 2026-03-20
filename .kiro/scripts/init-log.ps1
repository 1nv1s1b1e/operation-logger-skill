# Initialize operation-log.md in the current project directory
# Usage: powershell -File init-log.ps1 [-ProjectDir .] [-TaskDesc "Task description"]

param(
    [string]$ProjectDir = ".",
    [string]$TaskDesc = "Untitled Task"
)

$Date = Get-Date -Format "yyyy-MM-dd"
$Time = Get-Date -Format "HH:mm"
$LogFile = Join-Path $ProjectDir "operation-log.md"

if (Test-Path $LogFile) {
    Write-Host "operation-log.md already exists in $ProjectDir"
    Write-Host "To start a new session, add a session header manually."
    exit 0
}

$Content = @"
# Operation Log: $TaskDesc

> Started: $Date | Status: In Progress

## Running Summary

**Task**: $TaskDesc
**Current State**: Starting
**Key Files**: (none yet)
**Open Issues**: (none yet)
**Next Step**: Begin task

---

## Session: $Date

### Operations

#### [OP-001] PLAN | Task Initialization
- **Time**: $Time
- **Action**: Initialized operation log for task: $TaskDesc
- **Result**: Log created, ready to begin
- **Context**: Starting new task

---

## Final Summary
<!-- Fill this in when the task is complete -->

**Completed**:
**Total Operations**:
**Files Created**:
**Files Modified**:
**Key Decisions**:
**Outcome**:
"@

Set-Content -Path $LogFile -Value $Content -Encoding UTF8
Write-Host "Created $LogFile"
Write-Host "Task: $TaskDesc"
Write-Host "Session: $Date"
