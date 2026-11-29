#!/bin/sh
set -eu

origins=''

add() {
    case " $origins " in
        *" $1 "*) ;;
        *) origins="${origins:+$origins }$1" ;;
    esac
}

origin() {
    printf '%s' "$1" | sed -nE 's#^([A-Za-z][A-Za-z0-9+.-]*://[^/?#]+).*#\1#p' | tr 'A-Z' 'a-z'
}

case "$(printf '%s' "${ALLOW_ALL_CONNECTIONS_DANGEROUSLY:-false}" | tr 'A-Z' 'a-z')" in
    true|1|on|yes)
        origins='*'
        ;;
    *)
        for url in "${BARE_URL:+https://$BARE_URL}" "${TRIBE_API_URL:-}" "${JUNCTION_URL:-}" "${DIST_URL:-}" "${DIST_PHP_URL:-}"; do
            o=$(origin "$url")
            [ -n "$o" ] && add "$o"
        done
        for url in "${DIST_URL:-}" "${DIST_PHP_URL:-}"; do
            o=$(origin "$url")
            case "$o" in
                ''|*://www.*) ;;
                *) add "${o%%://*}://www.${o#*://}" ;;
            esac
        done
        ;;
esac

export CENTRIFUGO_CLIENT_ALLOWED_ORIGINS="$origins"
echo "allowed origins: $origins"
exec centrifugo --config=/centrifugo/data/config.json
