$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path $PSScriptRoot -Parent
. (Join-Path $PSScriptRoot 'Load-RailMindEnv.ps1')
Import-RailMindEnv (Join-Path $ProjectRoot '.env')

if ([string]::IsNullOrWhiteSpace($env:DB_PASSWORD)) {
    throw 'Enter your existing PostgreSQL password in the root .env file before starting the backend.'
}

if ([string]::IsNullOrWhiteSpace($env:JWT_SECRET)) {
    $bytes = New-Object byte[] 48
    $random = [System.Security.Cryptography.RandomNumberGenerator]::Create()
    try { $random.GetBytes($bytes) } finally { $random.Dispose() }
    $env:JWT_SECRET = [Convert]::ToBase64String($bytes).TrimEnd('=').Replace('+', '-').Replace('/', '_')
    Write-Output 'Generated a temporary local JWT secret for this backend process.'
}

if ([string]::IsNullOrWhiteSpace($env:SPRING_PROFILES_ACTIVE)) {
    $env:SPRING_PROFILES_ACTIVE = 'dev'
}

& (Join-Path $PSScriptRoot 'Ensure-RailMindDatabase.ps1') -ProjectRoot $ProjectRoot
if (-not $?) {
    throw 'Database preparation failed.'
}

Push-Location $ProjectRoot
try {
    mvn -f backend/pom.xml spring-boot:run
    if ($LASTEXITCODE -ne 0) {
        throw "Backend exited with code $LASTEXITCODE."
    }
} finally {
    Pop-Location
}
