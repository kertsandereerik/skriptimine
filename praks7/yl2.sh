#!/bin/bash

# küsib kujundi mõõtmed ja väljastab nummerdatud tärniread.
read -r -p "Sisesta ridade arv: " ridade_arv
read -r -p "Sisesta tärnide arv reas: " tarnide_arv

for (( rida = 1; rida <= ridade_arv; rida++ )); do
    printf '%d.' "$rida"
    for (( veerg = 1; veerg <= tarnide_arv; veerg++ )); do
        printf ' *'
    done
    printf '\n'
done
