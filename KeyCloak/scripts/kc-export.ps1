$defaultContainer = "fb__services__kc_eg"

$KC_CONTAINER = Read-Host -Prompt "Enter Keycloak container name [$defaultContainer]"

if ([string]::IsNullOrWhiteSpace($KC_CONTAINER)) {
    $KC_CONTAINER = $defaultContainer
}

docker exec $KC_CONTAINER /opt/keycloak/bin/kc.sh export --dir /tmp/export --realm fb --users realm_file

docker cp "${KC_CONTAINER}:/tmp/export/fb-realm.json" ../import/fb-realm.json