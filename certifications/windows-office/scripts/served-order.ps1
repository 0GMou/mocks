$path = "$HOME\Desktop\order.txt"
$lines = @(Get-Content $path -ErrorAction SilentlyContinue | ForEach-Object { $_.Trim() })
if ($lines[0] -ne $env:VAR_USER) {
    "The first line of $path is not the name of who asks"
    exit 1
}
if ($lines -notcontains 'served') {
    "$path does not say that it is served"
    exit 1
}
