#!/bin/bash

# väljastab nummerdatud kolmnurga, mille igal real on üks tärn rohkem.
read -r -p "Sisesta ridade arv: " ridade_arv

for (( rida = 1; rida <= ridade_arv; rida++ )); do
    printf '%d.' "$rida"
    for (( veerg = 1; veerg <= rida; veerg++ )); do
        printf ' *'
    done
    printf '\n'
done
