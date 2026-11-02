#!/usr/bin/env bash
# On main, TAG is "main". Otherwise read TAG from docker.tag.
set -eu

if [ "${GITHUB_REF:-}" = "refs/heads/main" ]; then
  tag=main
else
  if [ ! -f docker.tag ]; then
    echo "TAG is not set in docker.tag" >&2
    exit 1
  fi

  tag=$(grep -E '^[[:space:]]*TAG[[:space:]]*=' docker.tag | head -n 1 | cut -d= -f2- | tr -d '\r' | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' -e 's/^"//' -e "s/^'//" -e 's/"$//' -e "s/'$//")
  if [ -z "$tag" ]; then
    echo "TAG is not set in docker.tag" >&2
    exit 1
  fi
fi

if [ -n "${GITHUB_ENV:-}" ]; then
  echo "TAG=$tag" >> "$GITHUB_ENV"
fi

echo "TAG: $tag"
