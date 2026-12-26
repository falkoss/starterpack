#!/usr/bin/env bash
# SPDX-License-Identifier: {{licence}}
# The workspace's crates that crates.io does not have in their version yet, but for those with `publish = false` – as
# `names=<crate> <crate> …`, for the job `crates` of .github/workflows/release.yml.
set -euo pipefail
cd "$(dirname "$0")/.."
crates=$(cargo metadata --no-deps --locked --format-version 1 \
    | jq -r '.packages[] | select(.publish != []) | "\(.name) \(.version)"')
names=
while read -r name version; do
    [ -n "$name" ] || continue
    status=$(curl -sS --retry 3 -o /dev/null -w '%{http_code}' -A "{{name}} release (https://github.com/{{name}}/{{name}})" \
        "https://crates.io/api/v1/crates/$name/$version")
    case "$status" in
        200) echo "$name $version is on crates.io already" >&2 ;;
        404) names="$names $name" ;;
        *) echo "crates.io answered $status for $name $version" >&2; exit 1 ;;
    esac
done <<< "$crates"
echo "to publish:${names:- nothing}" >&2
echo "names=${names# }"
