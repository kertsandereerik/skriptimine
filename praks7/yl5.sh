#!/bin/bash

# väljastab nummerdatud kujundi, kus igal järgmisel real on üks tärn rohkem.
read -r -p "Sisesta ridade arv: " ridade_arv

for (( rida = 1; rida <= ridade_arv; rida++ )); do
    printf '%d.' "$rida"
    for (( veerg = 1; veerg <= ridade_arv; veerg++ )); do
        if (( veerg <= ridade_arv - rida )); then
            printf ' o'
        else
            printf ' *'
        fi
    done
    printf '\n'
done
