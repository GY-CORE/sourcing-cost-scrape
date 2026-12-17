$ErrorActionPreference = 'Stop'
function Run([string]$exe, [string[]]$argv) {
    Write-Host "+ $exe $($argv -join ' ')"
    & $exe @argv
    if ($LASTEXITCODE -ne 0) { throw "명령 실패($LASTEXITCODE): $exe $($argv -join ' ')" }
}
Run 'python' @('-m', 'compileall', '-q', '.')
