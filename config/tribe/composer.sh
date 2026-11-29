#!/bin/sh
set -e
cd /var/www/html

STAMP=vendor/.custom-composer.json
CUSTOM=custom/composer.json

composer install --no-interaction --optimize-autoloader

if ! cmp -s "$CUSTOM" "$STAMP" 2>/dev/null; then
    PACKAGES=$(php -r '
        $names = [];
        foreach ($argv as $i => $file) {
            if ($i === 0 || !is_file($file)) continue;
            $json = json_decode((string) file_get_contents($file), true) ?: [];
            foreach (["require", "require-dev"] as $key) {
                foreach (array_keys($json[$key] ?? []) as $name) {
                    if ($name !== "php" && !str_starts_with($name, "ext-")) $names[$name] = true;
                }
            }
        }
        echo implode(" ", array_keys($names));
    ' "$CUSTOM" "$STAMP")

    if [ -n "$PACKAGES" ]; then
        composer update $PACKAGES --with-all-dependencies --no-interaction --optimize-autoloader
    fi

    if [ -f "$CUSTOM" ]; then
        cp "$CUSTOM" "$STAMP"
    else
        rm -f "$STAMP"
    fi
fi

chown -R 33:33 vendor composer.lock 2>/dev/null || true
