if (Test-Path operation-log.md) {
    Get-Content operation-log.md -Head 15 | Write-Error
}
Write-Output '{"decision": "allow"}'
exit 0
