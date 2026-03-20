if (Test-Path operation-log.md) {
    Write-Output "[operation-logger] Log what you just did in operation-log.md. If this is every 5th operation, also update the Running Summary."
}
exit 0
