$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory C:\Store | Out-Null
Set-Content C:\Store\badge.txt $env:LEARNER_BADGE
Set-Content C:\Store\prepared.txt (Get-Date -Format s)
