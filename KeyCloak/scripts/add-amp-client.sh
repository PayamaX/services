#!/usr/bin/env bash
# Adds the AMP client of import/pax.json to a running Keycloak, which does not read that file again.
# Safe to run twice: what already exists is left as it is.
#
#   ./add-amp-client.sh <username>...
#
# Each username is a user of the pax realm who gets AMP's ADMIN role.
# KC_URL picks another server, KC_ADMIN another administrator of the master realm.
set -euo pipefail

[[ $# -gt 0 ]] || { echo "Usage: $0 <username>..." >&2; exit 2; }

url="${KC_URL:-https://auth.pax.no1.ir:1443}"
admin="${KC_ADMIN:-}"
realm_file="$(cd "$(dirname "$0")" && pwd)/../import/pax.json"

[[ -n "$admin" ]] || read -rp "Keycloak administrator on $url: " admin
read -rsp "Password of $admin: " password
echo

# The password goes through stdin, so it never shows up in the process list.
token=$(printf '%s' "$password" | curl -fsS "$url/realms/master/protocol/openid-connect/token" \
	-d grant_type=password -d client_id=admin-cli \
	--data-urlencode "username=$admin" --data-urlencode password@- | jq -er .access_token)
unset password

api() { # METHOD PATH [JSON]
	local args=(-fsS -X "$1" -H "Content-Type: application/json")
	[[ $# -lt 3 ]] || args+=(--data-binary "$3")
	curl "${args[@]}" -H @<(printf 'Authorization: Bearer %s' "$token") "$url/admin/realms/pax$2"
}

client_id() { api GET "/clients?clientId=$1" | jq -r '.[0].id // empty'; }

amp=$(client_id AMP)
if [[ -n "$amp" ]]; then
	echo "Client AMP already exists."
else
	api POST /clients "$(jq -c '.clients[] | select(.clientId == "AMP")' "$realm_file")"
	amp=$(client_id AMP)
	echo "Created client AMP."
fi

if [[ $(api GET "/clients/$amp/roles" | jq 'any(.name == "ADMIN")') == true ]]; then
	echo "Role AMP.ADMIN already exists."
else
	api POST "/clients/$amp/roles" '{"name":"ADMIN"}'
	echo "Created role AMP.ADMIN."
fi

role=$(api GET "/clients/$amp/roles/ADMIN" | jq -c '[.]')
for username in "$@"; do
	encoded=$(jq -rn --arg u "$username" '$u | @uri')
	user=$(api GET "/users?exact=true&username=$encoded" | jq -r '.[0].id // empty')
	[[ -n "$user" ]] || { echo "No user $username in realm pax." >&2; exit 1; }
	api POST "/users/$user/role-mappings/clients/$amp" "$role"
	echo "Granted AMP.ADMIN to $username."
done
