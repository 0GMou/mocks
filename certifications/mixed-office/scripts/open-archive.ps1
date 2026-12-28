$ErrorActionPreference = 'Stop'
# Sin esto, los administradores de una máquina sin dominio no lo son cuando entran desde otra.
$path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'
New-ItemProperty $path -Name LocalAccountTokenFilterPolicy -Value 1 -PropertyType DWord -Force | Out-Null
New-Item -ItemType Directory C:\Partes -Force | Out-Null
Set-Content C:\Partes\parte.txt $env:VAR_NOTICE -Encoding UTF8
