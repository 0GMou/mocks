# The folder is shared with everyone, only for reading.
$access = Get-SmbShareAccess -Name 'Archive' -ErrorAction Stop
$writers = $access | Where-Object { $_.AccessRight -ne 'Read' }
if ($writers) {
    "They can do more than read: $($writers.AccountName -join ', ')"
    exit 1
}
