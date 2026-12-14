$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path $PSScriptRoot -Parent
$FrontendPath = Join-Path $ProjectRoot 'frontend'

if (-not (Test-Path (Join-Path $FrontendPath 'node_modules'))) {
    Write-Output 'Installing frontend dependencies with npm ci...'
    Push-Location $FrontendPath
    try {
        npm ci
        if ($LASTEXITCODE -ne 0) { throw 'npm ci failed.' }
    } finally {
        Pop-Location
    }
}

Push-Location $FrontendPath
try {
    npm run dev -- --host 127.0.0.1
    if ($LASTEXITCODE -ne 0) {
        throw "Frontend exited with code $LASTEXITCODE."
    }
} finally {
    Pop-Location
}
