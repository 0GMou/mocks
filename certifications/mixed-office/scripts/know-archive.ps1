$ErrorActionPreference = 'Stop'
# Arranca más tarde que los demás servicios, y lo último lo necesita.
Start-Service WinRM
# Sin dominio, nadie dice a `desk` dónde está `archive` ni que puede fiarse de él.
Add-Content $env:SystemRoot\System32\drivers\etc\hosts "`r`n$env:MACHINE_ARCHIVE_ADDRESS archive"
Set-Item WSMan:\localhost\Client\TrustedHosts archive -Force
