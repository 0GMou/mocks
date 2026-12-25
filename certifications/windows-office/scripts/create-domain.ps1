$ErrorActionPreference = 'Stop'
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools | Out-Null
$key = ConvertTo-SecureString 'Restore-2025' -AsPlainText -Force
# Its DNS server refuses the names that end in `example`, and the domain is left without its zone.
Install-ADDSForest -DomainName vela.test -SafeModeAdministratorPassword $key -NoRebootOnCompletion -Force | Out-Null
