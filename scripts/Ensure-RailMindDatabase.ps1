param(
    [string]$ProjectRoot = (Split-Path $PSScriptRoot -Parent)
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Load-RailMindEnv.ps1')
Import-RailMindEnv (Join-Path $ProjectRoot '.env')

foreach ($required in 'DB_USERNAME', 'DB_PASSWORD', 'DB_NAME', 'DB_HOST', 'DB_PORT') {
    if ([string]::IsNullOrWhiteSpace([Environment]::GetEnvironmentVariable($required))) {
        throw "Set $required in the root .env file before continuing."
    }
}

if (-not (Get-Command psql -ErrorAction SilentlyContinue) -or
    -not (Get-Command createdb -ErrorAction SilentlyContinue)) {
    throw 'PostgreSQL command-line tools psql and createdb must be on PATH.'
}

$env:PGPASSWORD = $env:DB_PASSWORD
try {
    $vectorAvailable = & psql -h $env:DB_HOST -p $env:DB_PORT -U $env:DB_USERNAME -d postgres -tAc `
        "SELECT 1 FROM pg_available_extensions WHERE name = 'vector'"
    if ($LASTEXITCODE -ne 0) {
        throw 'Could not connect to the existing PostgreSQL server. Check DB_HOST, DB_PORT, DB_USERNAME and DB_PASSWORD in .env.'
    }
    if (($vectorAvailable | Out-String).Trim() -ne '1') {
        throw 'The existing PostgreSQL installation does not include pgvector. Install pgvector for this PostgreSQL version (without installing another PostgreSQL), then rerun this script.'
    }

    $databaseExists = & psql -h $env:DB_HOST -p $env:DB_PORT -U $env:DB_USERNAME -d postgres -tAc `
        "SELECT 1 FROM pg_database WHERE datname = '$($env:DB_NAME.Replace("'", "''"))'"
    if ($LASTEXITCODE -ne 0) {
        throw 'Could not inspect PostgreSQL databases. Check the .env database settings.'
    }

    if (($databaseExists | Out-String).Trim() -ne '1') {
        & createdb -h $env:DB_HOST -p $env:DB_PORT -U $env:DB_USERNAME -O $env:DB_USERNAME $env:DB_NAME
        if ($LASTEXITCODE -ne 0) {
            throw 'Could not create the railmind database. Use a PostgreSQL role permitted to create databases.'
        }
        Write-Output "Created database '$($env:DB_NAME)'; existing databases were not changed."
    } else {
        Write-Output "Database '$($env:DB_NAME)' already exists; leaving its data intact."
    }

    $vectorInstalled = & psql -h $env:DB_HOST -p $env:DB_PORT -U $env:DB_USERNAME -d $env:DB_NAME -tAc `
        "SELECT 1 FROM pg_extension WHERE extname = 'vector'"
    if ($LASTEXITCODE -ne 0) {
        throw 'Could not inspect extensions in the railmind database.'
    }
    if (($vectorInstalled | Out-String).Trim() -ne '1') {
        & psql -h $env:DB_HOST -p $env:DB_PORT -U $env:DB_USERNAME -d $env:DB_NAME -v ON_ERROR_STOP=1 -c 'CREATE EXTENSION vector'
        if ($LASTEXITCODE -ne 0) {
            throw 'Could not enable pgvector in the railmind database. Run CREATE EXTENSION vector as a PostgreSQL administrator.'
        }
    }

    Write-Output 'PostgreSQL connection, database, and pgvector extension are ready. Flyway creates/updates application tables when the backend starts.'
} finally {
    Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
}
