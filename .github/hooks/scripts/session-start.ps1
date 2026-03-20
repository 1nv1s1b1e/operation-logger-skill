$Input = [Console]::In.ReadToEnd()
$LogFile = "operation-log.md"
if (Test-Path $LogFile) {
    $Context = Get-Content $LogFile -Head 15 -Encoding UTF8 | Out-String
} else {
    $Context = "[operation-logger] No operation log found. Create operation-log.md for complex tasks."
}
if ([string]::IsNullOrEmpty($Context)) {
    Write-Output '{}'
    exit 0
}
$Escaped = $Context | python -c "import sys,json; print(json.dumps(sys.stdin.read(), ensure_ascii=False))"
Write-Output "{`"hookSpecificOutput`":{`"hookEventName`":`"SessionStart`",`"additionalContext`":$Escaped}}"
exit 0
