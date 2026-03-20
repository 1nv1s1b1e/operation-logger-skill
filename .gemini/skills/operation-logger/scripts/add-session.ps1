# Add a new session header to an existing operation log
# Usage: powershell -File add-session.ps1 [-LogFile operation-log.md] [-LastOp 0]

param(
    [string]$LogFile = "operation-log.md",
    [int]$LastOp = 0
)

$Date = Get-Date -Format "yyyy-MM-dd"
$Time = Get-Date -Format "HH:mm"
$NextOp = $LastOp + 1
$NextOpFmt = "{0:D3}" -f $NextOp
$LastOpFmt = "{0:D3}" -f $LastOp

if (-not (Test-Path $LogFile)) {
    Write-Host "Error: $LogFile not found. Use init-log.ps1 to create a new log."
    exit 1
}

$SessionBlock = @"

---

## Session: $Date (Resumed)

### Operations

#### [OP-$NextOpFmt] PLAN | Session Resumed
- **Time**: $Time
- **Action**: Resumed from previous session. Reviewed operation log.
- **Result**: Context restored from log. Ready to continue.
- **Context**: Continuing from OP-$LastOpFmt
"@

$Content = Get-Content $LogFile -Raw -Encoding UTF8

if ($Content.Contains("## Final Summary")) {
    $Content = $Content.Replace("## Final Summary", "$SessionBlock`n`n## Final Summary")
    [System.IO.File]::WriteAllText($LogFile, $Content, [System.Text.UTF8Encoding]::new($false))
    Write-Host "New session added to $LogFile"
} else {
    Add-Content -Path $LogFile -Value $SessionBlock -Encoding UTF8
    Write-Host "New session appended to $LogFile"
}

Write-Host "Next operation: OP-$NextOpFmt"
