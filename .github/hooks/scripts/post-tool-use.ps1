$Input = [Console]::In.ReadToEnd()
Write-Output '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"[operation-logger] Log what you just did in operation-log.md. If this is every 5th operation, also update the Running Summary."}}'
exit 0
