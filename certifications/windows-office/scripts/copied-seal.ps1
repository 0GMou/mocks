$copy = Get-Content $HOME\seal.txt -ErrorAction SilentlyContinue
if ($copy -ne $env:VAR_SEAL) {
    "$HOME\seal.txt does not have the seal"
    exit 1
}
