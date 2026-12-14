$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path $PSScriptRoot -Parent

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    throw 'Docker CLI is not installed. Redis and Kafka are required for full local behavior.'
}

docker info *> $null
if ($LASTEXITCODE -ne 0) {
    throw 'Docker Desktop is installed but its daemon is not running. Start Docker Desktop, then rerun this script.'
}

docker compose -f (Join-Path $ProjectRoot 'docker-compose.local.yml') up -d
if ($LASTEXITCODE -ne 0) {
    throw 'Could not start local Redis/Kafka. This compose file does not create or start PostgreSQL.'
}
Write-Output 'Started only Redis and Kafka. PostgreSQL continues to use the existing Windows service.'
