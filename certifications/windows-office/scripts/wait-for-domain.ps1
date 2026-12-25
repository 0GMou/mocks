# The machine answers before the domain is ready.
$ErrorActionPreference = 'Stop'
while ($true) { try { Get-ADDomain | Out-Null; break } catch { Start-Sleep 5 } }
# The others find it by its name.
while (-not (Resolve-DnsName _ldap._tcp.dc._msdcs.vela.test -Type SRV -ErrorAction SilentlyContinue)) { Start-Sleep 5 }
$key = ConvertTo-SecureString 'Joining-2025' -AsPlainText -Force
New-ADUser joiner -AccountPassword $key -Enabled $true
