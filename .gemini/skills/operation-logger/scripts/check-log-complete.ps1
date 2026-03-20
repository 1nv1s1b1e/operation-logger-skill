# operation-logger: Check if operation log Final Summary is filled in
# Used by stop/agentStop hooks to prevent premature session end.

$LogFile = "operation-log.md"

if (-not (Test-Path $LogFile)) {
    exit 0
}

$Content = Get-Content $LogFile -Raw -Encoding UTF8

# Count total operations
$TotalOps = ([regex]::Matches($Content, '#### \[OP-')).Count

# Check if Final Summary Completed field has a date
$Completed = ([regex]::Matches($Content, '(?m)^\*\*Completed\*\*: \d')).Count

# Count errors and fixes
$Errors = ([regex]::Matches($Content, '\] ERROR \|')).Count
$Fixes = ([regex]::Matches($Content, '\] FIX \|')).Count

if ($Completed -gt 0) {
    Write-Output "{`"followup_message`": `"[operation-logger] Operation log complete ($TotalOps operations logged). Final Summary filled in.`"}"
} elseif ($TotalOps -eq 0) {
    exit 0
} else {
    $Unresolved = ""
    if ($Errors -gt $Fixes) {
        $Diff = $Errors - $Fixes
        $Unresolved = " $Diff unresolved error(s)."
    }
    Write-Output "{`"followup_message`": `"[operation-logger] Operation log incomplete ($TotalOps operations logged).$Unresolved Please fill in the Final Summary section of operation-log.md.`"}"
}
exit 0
