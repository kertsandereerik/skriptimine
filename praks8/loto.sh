#!/bin/bash

ajutine=$(mktemp)

while [ "$(wc -l < "$ajutine")" -lt 5 ]; do
    number=$((RANDOM % 50 + 1))

    if ! grep -qx "$number" "$ajutine"; then
        echo "$number" >> "$ajutine"
    fi
done

echo "1. Kuva terminalis"
echo "2. Salvesta faili"
read -p "Vali 1 või 2: " valik

if [ "$valik" = "1" ]; then
    date "+%d.%m.%Y %H:%M:%S"
    cat "$ajutine"
elif [ "$valik" = "2" ]; then
    date "+%d.%m.%Y %H:%M:%S" >> loto.txt
    cat "$ajutine" >> loto.txt
    echo "" >> loto.txt
    echo "Tulemus salvestatud faili loto.txt"
else
    echo "Vale valik!"
fi

rm "$ajutine"



