$ErrorActionPreference = 'Stop'
$filter = "ApplicationID='55c92734-d682-4d71-983e-d6ec3f16059f' AND PartialProductKey IS NOT NULL"
$license = Get-CimInstance SoftwareLicensingProduct -Filter $filter | Select-Object -First 1
$end = (Get-Date).AddMinutes($license.GracePeriodRemaining)
Set-Content C:\Fin.txt $end.ToString('yyyy-MM-dd')
