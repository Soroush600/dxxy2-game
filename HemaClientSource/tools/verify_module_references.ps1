param(
    [string]$Root = ".",
    [string[]]$ModuleNames = @(
        "engine",
        "script/network/data_exchange",
        "script/attribute_control/team_memory"
    ),
    [string]$Output = "./docs/module_reference_report.txt"
)

$rootPath = Resolve-Path $Root
$outputLines = New-Object System.Collections.Generic.List[string]
$luaFiles = Get-ChildItem -Path $rootPath -Recurse -File -Filter *.lua

foreach ($moduleName in $ModuleNames) {
    $escaped = [regex]::Escape($moduleName)
    $matches = Select-String -Path $luaFiles.FullName -Pattern $escaped -ErrorAction SilentlyContinue
    $outputLines.Add("[Module] $moduleName")
    if ($matches) {
        foreach ($match in $matches) {
            $relativePath = Resolve-Path -Relative -LiteralPath $match.Path
            $lineText = $match.Line.Trim()
            $outputLines.Add("${relativePath}:$($match.LineNumber):$lineText")
        }
    } else {
        $outputLines.Add("No references found")
    }
    $outputLines.Add("")
}

Set-Content -LiteralPath $Output -Value $outputLines -Encoding UTF8
Write-Output "Reference report written to $Output"