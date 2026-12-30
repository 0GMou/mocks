$ErrorActionPreference = 'Stop'
Install-WindowsFeature Web-Server -IncludeManagementTools | Out-Null
Import-Module WebAdministration
# El cortafuegos deja pasar el puerto 80 al instalarlo, pero no este.
if (-not (Get-WebBinding -Port 8080)) {
    New-WebBinding -Name 'Default Web Site' -Protocol http -Port 8080
}
Set-Content C:\inetpub\wwwroot\aviso.txt $env:VAR_NOTICE -Encoding UTF8
