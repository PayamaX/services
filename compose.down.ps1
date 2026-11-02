Clear-Host
. "$PSScriptRoot\compose.tag.ps1"
$env:PRT_PFX = 1
docker compose --profile api -f compose.build.yml down -v