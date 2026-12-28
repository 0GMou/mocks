# An account can have more than what is asked for, but not less.
$right = [Security.AccessControl.FileSystemRights]$env:PARAM_RIGHT
$name = "(^|\\)$([regex]::Escape($env:PARAM_ACCOUNT))$"
$rules = (Get-Acl $env:PARAM_FOLDER -ErrorAction Stop).Access
$rules = $rules | Where-Object { $_.AccessControlType -eq 'Allow' -and "$($_.IdentityReference)" -match $name }
if (-not ($rules | Where-Object { ($_.FileSystemRights -band $right) -eq $right })) {
    "$env:PARAM_ACCOUNT does not have $env:PARAM_RIGHT in $env:PARAM_FOLDER"
    exit 1
}
