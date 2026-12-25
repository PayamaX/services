$defaultContainer = "pax__svc__kc_eg"

$KC_CONTAINER = Read-Host -Prompt "Enter Keycloak container name [$defaultContainer]"

if ([string]::IsNullOrWhiteSpace($KC_CONTAINER)) {
	$KC_CONTAINER = $defaultContainer
}

# docker exec does not inherit env from the running entrypoint. secret-entry.sh
# loads KC_DB_PASSWORD and KC_BOOTSTRAP_ADMIN_PASSWORD; the image sets
# KC_BOOTSTRAP_ADMIN_USERNAME, and Keycloak rejects that username without the password.
# The running server already binds management port 9000, so export uses 9001.
docker exec $KC_CONTAINER /bin/sh /opt/keycloak/secret-entry.sh export --optimized --dir /tmp/export --realm pax --users realm_file --http-management-port=9001
if ($LASTEXITCODE -ne 0) {
	throw "Keycloak export failed with exit code $LASTEXITCODE"
}

docker cp "${KC_CONTAINER}:/tmp/export/pax-realm.json" ../import/pax.json
if ($LASTEXITCODE -ne 0) {
	throw "Failed to copy exported realm (exit code $LASTEXITCODE)"
}