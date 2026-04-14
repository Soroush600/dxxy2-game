param(
    [string]$Root = "."
)

$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

& (Join-Path $scriptRoot "scan_chinese_identifiers.ps1") -Root $Root -Output "./docs/chinese_identifier_report.txt"
& (Join-Path $scriptRoot "verify_module_references.ps1") -Root $Root -Output "./docs/module_reference_report.txt"

Write-Output "Migration checks finished"