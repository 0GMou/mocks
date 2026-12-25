$ErrorActionPreference = 'Stop'
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools | Out-Null
$key = ConvertTo-SecureString 'Restore-2025' -AsPlainText -Force
Install-ADDSForest -DomainName vela.example -SafeModeAdministratorPassword $key -NoRebootOnCompletion -Force | Out-Null
