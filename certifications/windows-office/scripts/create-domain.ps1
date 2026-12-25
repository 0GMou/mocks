$ErrorActionPreference = 'Stop'
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools | Out-Null
$key = ConvertTo-SecureString 'Restore-2025' -AsPlainText -Force
Install-ADDSForest -DomainName vela.test -SafeModeAdministratorPassword $key -NoRebootOnCompletion -Force | Out-Null
