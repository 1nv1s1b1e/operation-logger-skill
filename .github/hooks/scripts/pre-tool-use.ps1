$Input = [Console]::In.ReadToEnd()
$LogFile = "operation-log.md"
if (-not (Test-Path $LogFile)) {
    Write-Output '{}'
    exit 0
}
$Context = Get-Content $LogFile -Head 15 -Encoding UTF8 | Out-String
if ([string]::IsNullOrEmpty($Context)) {
    Write-Output '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"allow"}}'
    exit 0
}
$Escaped = $Context | python -c "import sys,json; print(json.dumps(sys.stdin.read(), ensure_ascii=False))"
Write-Output "{`"hookSpecificOutput`":{`"hookEventName`":`"PreToolUse`",`"permissionDecision`":`"allow`",`"additionalContext`":$Escaped}}"
exit 0
