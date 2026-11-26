param(
	[string]$c
)

Clear-Host

$envNames = @( & (Join-Path (Join-Path (Split-Path -Parent $PSScriptRoot) "scripts") "env.ps1") -Repo $PSScriptRoot )
$paxTag = & (Join-Path (Join-Path (Split-Path -Parent $PSScriptRoot) "scripts") "tag.ps1") -Repo $PSScriptRoot
$savedPaxTag = $env:PAX_TAG
$env:PAX_TAG = $paxTag

$env:PAX_TAG 

try {
	$buildArgs = @()
	foreach ($name in $envNames) {
		if ([string]::IsNullOrWhiteSpace($name)) {
			continue
		}

		$buildArgs += "--build-arg"
		$buildArgs += $name
	}

	# Get container name
	if ($PSBoundParameters.ContainsKey('c')) {
		$container = $c
	}
	else {
		$container = Read-Host "Enter container name (of leave empty to build all)"
	}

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
	Write-Host "PAX_ADMIN_URL: $env:PAX_ADMIN_URL"


	if ($container) {
		Write-Host "container $container"
		docker compose -f compose.yml build --with-dependencies @buildArgs $container
		if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
		docker compose -f compose.yml up -d $container
	}
	else {
		Write-Host "No container"
		docker compose -f compose.yml down -v
		docker compose -f compose.yml build --no-cache @buildArgs
		docker compose -f compose.yml up -d
	}
}
finally {
	$env:PAX_TAG = $savedPaxTag
}
