$LogFile = "operation-log.md"
if (-not (Test-Path $LogFile)) { exit 0 }
$Content = Get-Content $LogFile -Raw -Encoding UTF8
$TotalOps = ([regex]::Matches($Content, '#### \[OP-')).Count
$Completed = ([regex]::Matches($Content, '(?m)^\*\*Completed\*\*: \d')).Count
if ($TotalOps -eq 0) { exit 0 }
if ($Completed -gt 0) {
    Write-Output "{`"followup_message`": `"[operation-logger] Operation log complete ($TotalOps operations). Final Summary filled in.`"}"
} else {
    Write-Output "{`"followup_message`": `"[operation-logger] Operation log has $TotalOps operations but no Final Summary. Please fill in the Final Summary section.`"}"
}
exit 0
