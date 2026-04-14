<#
.SYNOPSIS
  Independent git commit script - runs detached from VS Code
#>
$ErrorActionPreference = "Continue"
$root = "d:\收纳盒\项目\2026_GGE_HMXY\代码封存\07修改中文编码\HemaClientSource"
$log = "$root\_git_result.txt"

Set-Location $root
"[START] $(Get-Date)" | Out-File $log

# Kill all git processes
Get-Process git -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep 3

# Remove any lock file 
$lockPath = "$root\.git\index.lock"
if (Test-Path $lockPath) {
    Remove-Item $lockPath -Force -ErrorAction SilentlyContinue
    Start-Sleep 1
}
"[LOCK] exists=$(Test-Path $lockPath)" | Out-File $log -Append

# Git add
& git add -A 2>&1 | Out-File $log -Append
"[ADD] exit=$LASTEXITCODE" | Out-File $log -Append

# Git commit
& git commit -m "Phase 4-7: invert all remaining cn->en pairs and create new En wrappers (200+ files)" 2>&1 | Out-File $log -Append
"[COMMIT] exit=$LASTEXITCODE" | Out-File $log -Append

# Git log
& git log --oneline -1 2>&1 | Out-File $log -Append
"[DONE] $(Get-Date)" | Out-File $log -Append
