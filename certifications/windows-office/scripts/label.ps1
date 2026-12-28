# It says which lines are wrong. A hardware address can be written with `:`, with `-` or without them.
$lines = @(Get-Content C:\Label.txt -ErrorAction SilentlyContinue | ForEach-Object { $_.Trim() })
$wrong = @()
if ($lines[0] -ne $env:VAR_USER) { $wrong += 'the name' }
if ($lines[1] -ne $env:MACHINE_SERVER_ADDRESS) { $wrong += 'the address' }
if (($lines[2] -replace '[:-]') -ne ($env:MACHINE_SERVER_MAC -replace '[:-]')) { $wrong += 'the hardware address' }
if ($wrong) {
    "Missing or wrong in C:\Label.txt: $($wrong -join ', ')"
    exit 1
}
