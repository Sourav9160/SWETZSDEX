# Replace YOUR_USERNAME with your GitHub username, then run:
#   powershell -ExecutionPolicy Bypass -File d:\SWETZS\push-to-github.ps1

param(
  [Parameter(Mandatory = $true)]
  [string]$GitHubUsername
)

$git = "C:\Program Files\Git\bin\git.exe"
$repo = "https://github.com/$GitHubUsername/SWETZS2.git"

& $git -c safe.directory=D:/SWETZS -C "D:\SWETZS" remote remove origin 2>$null
& $git -c safe.directory=D:/SWETZS -C "D:\SWETZS" remote add origin $repo
& $git -c safe.directory=D:/SWETZS -C "D:\SWETZS" push -u origin main

Write-Host "Done! View at: https://github.com/$GitHubUsername/SWETZS2"
