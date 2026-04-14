Set-Location "D:\收纳盒\项目\2026_GGE_HMXY\代码封存\07修改中文编码\HemaClientSource"
git log --oneline -5 2>&1 | Out-File "D:\收纳盒\项目\2026_GGE_HMXY\代码封存\07修改中文编码\HemaClientSource\_git_check.txt"
git status --short 2>&1 | Select-Object -First 5 | Out-File "D:\收纳盒\项目\2026_GGE_HMXY\代码封存\07修改中文编码\HemaClientSource\_git_check.txt" -Append
"---DONE---" | Out-File "D:\收纳盒\项目\2026_GGE_HMXY\代码封存\07修改中文编码\HemaClientSource\_git_check.txt" -Append
