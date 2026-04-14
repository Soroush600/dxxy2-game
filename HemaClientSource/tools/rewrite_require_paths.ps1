param(
    [string]$Root = ".",
    [string]$MappingFile = "./docs/module_alias_map.tsv"
)

$rootPath = (Resolve-Path $Root).Path
$mappingPath = Join-Path $rootPath ($MappingFile -replace "^\.\\", "")

if (-not (Test-Path -LiteralPath $mappingPath)) {
    throw "Mapping file not found: $mappingPath"
}

function Get-FileEncodingInfo {
    param([string]$Path)

    $bytes = [System.IO.File]::ReadAllBytes($Path)
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        return @{ Encoding = [System.Text.Encoding]::UTF8; HasBom = $true; Text = [System.Text.Encoding]::UTF8.GetString($bytes, 3, $bytes.Length - 3) }
    }
    if ($bytes.Length -ge 2 -and $bytes[0] -eq 0xFF -and $bytes[1] -eq 0xFE) {
        return @{ Encoding = [System.Text.Encoding]::Unicode; HasBom = $true; Text = [System.Text.Encoding]::Unicode.GetString($bytes, 2, $bytes.Length - 2) }
    }
    $encoding = [System.Text.Encoding]::Default
    return @{ Encoding = $encoding; HasBom = $false; Text = $encoding.GetString($bytes) }
}

function Write-FilePreserveEncoding {
    param(
        [string]$Path,
        [string]$Text,
        [hashtable]$Info
    )

    $encoding = $Info.Encoding
    $bytes = $encoding.GetBytes($Text)
    if ($Info.HasBom -and $encoding.GetPreamble().Length -gt 0) {
        $bytes = $encoding.GetPreamble() + $bytes
    }
    [System.IO.File]::WriteAllBytes($Path, $bytes)
}

$mappingRows = Get-Content -LiteralPath $mappingPath | Select-Object -Skip 1
$mappings = New-Object System.Collections.Generic.List[object]
$wrapperPaths = New-Object System.Collections.Generic.HashSet[string]
$canonicalAliasByOriginal = @{}
$aliasNormalization = @{}

foreach ($row in $mappingRows) {
    if ([string]::IsNullOrWhiteSpace($row)) {
        continue
    }
    $parts = $row -split "`t"
    if ($parts.Count -lt 2) {
        continue
    }
    $original = $parts[0]
    $alias = $parts[1]
    $mappings.Add([pscustomobject]@{ Original = $original; Alias = $alias })
    $canonicalAliasByOriginal[$original] = $alias
    [void]$wrapperPaths.Add((Join-Path $rootPath (($alias -replace "/", "\") + ".lua")))
}

$wrapperPattern = [regex]'^[\s\r\n]*return require\((?:"|\'')(?<name>[^"\'']+)(?:"|\'')\)[\s\r\n]*$'

Get-ChildItem -Path $rootPath -Recurse -File -Filter *.lua | ForEach-Object {
    $info = Get-FileEncodingInfo -Path $_.FullName
    $text = $info.Text
    $match = $wrapperPattern.Match($text)
    if (-not $match.Success) {
        return
    }

    $targetModule = $match.Groups["name"].Value

    $relativePath = $_.FullName.Substring($rootPath.Length).TrimStart("\")
    $aliasModule = ($relativePath -replace "\\", "/") -replace "\.lua$", ""
    if ($canonicalAliasByOriginal.ContainsKey($targetModule)) {
        $canonicalAlias = $canonicalAliasByOriginal[$targetModule]
    } else {
        $canonicalAlias = $targetModule
    }

    if ($aliasModule -ne $canonicalAlias) {
        $aliasNormalization[$aliasModule] = $canonicalAlias
    }
}

$rewrittenFiles = 0

Get-ChildItem -Path $rootPath -Recurse -File -Filter *.lua | ForEach-Object {
    if ($wrapperPaths.Contains($_.FullName)) {
        return
    }

    $info = Get-FileEncodingInfo -Path $_.FullName
    $text = $info.Text
    $updated = $text

    foreach ($mapping in $mappings) {
        $searchDouble = 'require("' + $mapping.Original + '")'
        $replaceDouble = 'require("' + $mapping.Alias + '")'
        $searchSingle = "require('" + $mapping.Original + "')"
        $replaceSingle = "require('" + $mapping.Alias + "')"
        $updated = $updated.Replace($searchDouble, $replaceDouble)
        $updated = $updated.Replace($searchSingle, $replaceSingle)
    }

    foreach ($legacyAlias in $aliasNormalization.Keys) {
        $canonicalAlias = $aliasNormalization[$legacyAlias]
        $searchDouble = 'require("' + $legacyAlias + '")'
        $replaceDouble = 'require("' + $canonicalAlias + '")'
        $searchSingle = "require('" + $legacyAlias + "')"
        $replaceSingle = "require('" + $canonicalAlias + "')"
        $updated = $updated.Replace($searchDouble, $replaceDouble)
        $updated = $updated.Replace($searchSingle, $replaceSingle)
    }

    if ($updated -ne $text) {
        Write-FilePreserveEncoding -Path $_.FullName -Text $updated -Info $info
        $rewrittenFiles += 1
    }
}

Write-Output ("Rewrote require paths in {0} files" -f $rewrittenFiles)