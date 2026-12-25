# Recreates one service (-c name) or asks which. The work is done by recompose.ps1 in the workspace folder.
param(
	[string]$c
)

$service = @{}
if ($PSBoundParameters.ContainsKey("c")) { $service.Service = $c }
& (Join-Path (Split-Path -Parent $PSScriptRoot) "recompose.ps1") -Compose $PSScriptRoot @service
exit $LASTEXITCODE
