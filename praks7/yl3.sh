#!/bin/bash

# joonistab kasutaja antud mõõtudega nummerdatud tärniraami.
read -r -p "Sisesta ridade arv: " ridade_arv
read -r -p "Sisesta tärnide arv reas: " tarnide_arv

for (( rida = 1; rida <= ridade_arv; rida++ )); do
    printf '%d.' "$rida"
    for (( veerg = 1; veerg <= tarnide_arv; veerg++ )); do
        if (( rida == 1 || rida == ridade_arv || veerg == 1 || veerg == tarnide_arv )); then
            printf ' *'
        else
            printf '  '
        fi
    done
    printf '\n'
done
