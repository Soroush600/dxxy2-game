param(
    [string]$Root = ".",
    [string]$Output = "./docs/chinese_identifier_report.txt"
)

$rootPath = Resolve-Path $Root
$patterns = @("*.lua", "*.md", "*.ini", "*.txt", "*.bat")
$regex = [regex]"[\p{IsCJKUnifiedIdeographs}]"

$fileResults = New-Object System.Collections.Generic.List[string]
$lineResults = New-Object System.Collections.Generic.List[string]

Get-ChildItem -Path $rootPath -Recurse -File -Include $patterns | ForEach-Object {
    $relativePath = Resolve-Path -Relative -LiteralPath $_.FullName
    if ($regex.IsMatch($relativePath)) {
        $fileResults.Add($relativePath)
    }

    $lineNumber = 0
    Get-Content -LiteralPath $_.FullName -ErrorAction SilentlyContinue | ForEach-Object {
        $lineNumber += 1
        if ($regex.IsMatch($_)) {
            $lineText = $_ -replace "`0", ""
            $lineResults.Add([string]::Concat($relativePath, ":", [string]$lineNumber, ":", $lineText))
        }
    }
}

$outputLines = New-Object System.Collections.Generic.List[string]
$outputLines.Add("[Chinese Paths]")
$fileResults | Sort-Object -Unique | ForEach-Object { $outputLines.Add($_) }
$outputLines.Add("")
$outputLines.Add("[Chinese Content]")
$lineResults | Select-Object -First 2000 | ForEach-Object { $outputLines.Add($_) }

Set-Content -LiteralPath $Output -Value $outputLines -Encoding UTF8
Write-Output "Report written to $Output"