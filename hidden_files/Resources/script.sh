#!/bin/bash

BASE_URL="http://localhost/.hidden/"
OUTPUT="README.txt"

echo "" > "$OUTPUT"

crawl() {
    local url="$1"
    html=$(curl -s "$url")

    links=$(echo "$html" \
        | sed -n 's/.*href="\([^"]*\/\)".*/\1/p' \
        | grep -v "^\.\./$")

    if curl --silent --head --fail "${url}README" >/dev/null; then
        content=$(curl -s "${url}README")
        echo "[✔] Trouvé README à ${url}README"
        echo "$content"
        if echo "$content" | grep -iq "flag"; then
            echo "===== README with FLAG at ${url} =====" >> "$OUTPUT"
            echo "$content" >> "$OUTPUT"
            echo -e "\n\n" >> "$OUTPUT"
            exit 0
        fi
    fi
    for folder in $links; do
        crawl "${url}${folder}"
    done
}

crawl "$BASE_URL"

echo "[✔] Terminé : tous les README contenant 'flag' sont dans $OUTPUT"
