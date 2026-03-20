if (Test-Path operation-log.md) {
    Write-Output "[operation-logger] Active operation log detected. If you have not read operation-log.md in this conversation, read it now to restore context before proceeding."
}
exit 0
