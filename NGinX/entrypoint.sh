#!/bin/sh
set -eu

mkdir -p /etc/letsencrypt /var/lib/letsencrypt /var/log/letsencrypt

if [ "${PAX_NGINX_SSL:-false}" = "true" ]; then
# Cloudflare error 6111 means the Authorization header was not "Bearer <token>".
# Newlines, a UTF-8 BOM, quotes, or a copied "Bearer " prefix all produce that.
token_len=$(python3 - <<'PY'
import os
import pathlib
import sys

def clean(raw: str) -> str:
    raw = raw.replace("\ufeff", "")
    prefixes = (
        "bearer ",
        "authorization:bearer ",
        "authorization:",
        "dns_cloudflare_api_token=",
        "cloudflare_api_token=",
    )
    changed = True
    while changed:
        changed = False
        raw = raw.strip()
        if len(raw) >= 2 and raw[0] == raw[-1] and raw[0] in "\"'":
            raw = raw[1:-1]
            changed = True
            continue
        lowered = raw.lower()
        for prefix in prefixes:
            if lowered.startswith(prefix):
                raw = raw[len(prefix):]
                changed = True
                break
    return "".join(raw.split())

def ok(token: str) -> bool:
    # Cloudflare tokens are 40–80 characters. Reject only characters that
    # make the Authorization header invalid.
    return bool(token) and all(33 <= ord(c) <= 126 and c not in "\"'" for c in token)

env_raw = os.environ.get("CLOUDFLARE_API_TOKEN", "")
file_path = pathlib.Path("/etc/cloudflare.token")
file_raw = file_path.read_text(encoding="utf-8", errors="replace") if file_path.is_file() else ""
env_token = clean(env_raw)
file_token = clean(file_raw)

if env_raw.strip() and not ok(env_token):
    sys.stderr.write(
        "CLOUDFLARE_API_TOKEN from the environment cannot be sent as a Bearer token "
        f"(length {len(env_token)}). Paste only the token, without quotes or a Bearer prefix.\n"
    )
    sys.exit(1)

token = env_token or file_token
if not ok(token):
    sys.stderr.write("CLOUDFLARE_API_TOKEN is not set\n")
    sys.exit(1)

creds = pathlib.Path("/etc/cloudflare.ini")
creds.write_text(f"dns_cloudflare_api_token = {token}\n", encoding="ascii", newline="\n")
os.chmod(creds, 0o600)
print(len(token))
PY
)
echo "Using Cloudflare API token (${token_len} characters)"

email="${CERTBOT_EMAIL:-admin@pax.no1.ir}"
creds=/etc/cloudflare.ini
propagation="${CERTBOT_DNS_PROPAGATION_SECONDS:-30}"

for domain in api.pax.no1.ir auth.pax.no1.ir admin.pax.no1.ir; do
    certbot certonly \
        --non-interactive \
        --agree-tos \
        --no-eff-email \
        --email "$email" \
        --dns-cloudflare \
        --dns-cloudflare-credentials "$creds" \
        --dns-cloudflare-propagation-seconds "$propagation" \
        --keep-until-expiring \
        --cert-name "$domain" \
        -d "$domain"
done

# Certbot recommends renewing twice a day. Reload nginx only when a cert changes.
nohup sh -c 'while true; do sleep 12h; certbot renew --quiet --deploy-hook "nginx -s reload" || echo "certbot renew failed" >&2; done' &
fi

# The TLS server blocks follow the runtime flag. A build-time copy cannot see
# the value prod compose sets, and appending on every start would duplicate them.
if [ "${PAX_NGINX_SSL:-false}" = "true" ]; then
    cp /etc/nginx/nginx.ssl.conf /etc/nginx/conf.d/ssl.conf
else
    rm -f /etc/nginx/conf.d/ssl.conf
fi

exec /docker-entrypoint.sh "$@"
