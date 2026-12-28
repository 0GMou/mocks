$ErrorActionPreference = 'Stop'
Set-DnsClientServerAddress -InterfaceAlias office -ServerAddresses $env:MACHINE_DC1_ADDRESS
$key = ConvertTo-SecureString 'Joining-2025' -AsPlainText -Force
$who = New-Object PSCredential 'joiner@vela.test', $key
Add-Computer -DomainName vela.test -Credential $who -Force
