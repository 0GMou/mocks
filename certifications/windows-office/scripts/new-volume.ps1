$volume = Get-Volume S -ErrorAction SilentlyContinue
if (-not $volume) { 'There is no volume with the letter S'; exit 1 }
if ((Get-Partition -DriveLetter S).DiskNumber -eq (Get-Partition -DriveLetter C).DiskNumber) {
    'S: is in the disk of the system'
    exit 1
}
if ($volume.FileSystem -ne 'NTFS') { 'S: does not have NTFS'; exit 1 }
if ($volume.FileSystemLabel -ne 'Store') { "The label of S: is '$($volume.FileSystemLabel)'"; exit 1 }
