# Se admite un día de diferencia, porque la hora puede cambiarlo.
$filter = "ApplicationID='55c92734-d682-4d71-983e-d6ec3f16059f' AND PartialProductKey IS NOT NULL"
$license = Get-CimInstance SoftwareLicensingProduct -Filter $filter -ErrorAction Stop | Select-Object -First 1
$end = (Get-Date).AddMinutes($license.GracePeriodRemaining).Date
$text = "$(Get-Content C:\Fin.txt -TotalCount 1 -ErrorAction SilentlyContinue)".Trim()
$written = [datetime]::MinValue
$any = [Globalization.CultureInfo]::InvariantCulture
if (-not [datetime]::TryParseExact($text, 'yyyy-MM-dd', $any, 'None', [ref]$written)) {
    'C:\Fin.txt no tiene un día escrito como 2027-01-31'
    exit 1
}
if ([Math]::Abs(($written - $end).TotalDays) -gt 1) {
    "$text no es el día que dice Windows"
    exit 1
}
