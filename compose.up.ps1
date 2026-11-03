param(
    [string]$c
)

Clear-Host

@( & (Join-Path $PSScriptRoot "env.ps1") ) & (Join-Path $PSScriptRoot "tag.ps1")

# Get container name
if ($PSBoundParameters.ContainsKey('c')) {
    $container = $c
}
else {
    $container = Read-Host "Enter container name (of leave empty to build all)"
}

Copy-Item .\+env .env -Force
./OpenSearch/Engine/scripts/build-certificates.ps1
Copy-Item .tls ./PayamaX/Api/ -Recurse -Force
Copy-Item .tls ./OpenSearch/Engine/ -Recurse -Force
Copy-Item .tls ./OpenSearch/UI/ -Recurse -Force

$env:PAX_IMAGES_SUFFIX = "local"

$env:PAX_KC_URL = $env:PAX_AUTH_REALM_URL -replace '/realms/[^/]+$', ''
$env:PAX_KC_REALM = $env:PAX_AUTH_REALM_URL -replace '^.*/realms/', ''

Write-Host "PAX_KC_URL: $env:PAX_KC_URL"
Write-Host "PAX_KC_REALM: $env:PAX_KC_REALM"
Write-Host "PAX_AUTH_REALM_URL: $env:PAX_AUTH_REALM_URL"

if ($container) {
	Write-Host "container $container"
    docker compose --profile api -f compose.build.yml up -d --build $container
}
else {
	Write-Host "No container"
    docker compose --profile api -f compose.build.yml down -v
    docker compose --profile api -f compose.build.yml build --no-cache
    docker compose --profile api -f compose.build.yml up -d
}